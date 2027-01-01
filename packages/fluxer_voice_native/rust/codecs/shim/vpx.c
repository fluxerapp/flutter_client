#include <stdlib.h>
#include <string.h>

#include "picture.h"
#include "vpx/vp8cx.h"
#include "vpx/vp8dx.h"
#include "vpx/vpx_decoder.h"
#include "vpx/vpx_encoder.h"

enum { kLayers = 2 };

static const unsigned int kBaseRatePercent = 60;

typedef struct FluxerVpxEncoder {
  vpx_codec_ctx_t codec;
  vpx_codec_enc_cfg_t config;
  unsigned int step;
} FluxerVpxEncoder;

typedef struct FluxerUnit {
  const uint8_t *data;
  size_t len;
  uint8_t keyframe;
  uint8_t temporal_id;
} FluxerUnit;

vpx_codec_ctx_t *fluxer_vpx_decoder_open(int vp9, unsigned int threads) {
  vpx_codec_ctx_t *codec = calloc(1, sizeof(*codec));
  vpx_codec_dec_cfg_t config = {0};
  config.threads = threads;
  if (codec == NULL) {
    return NULL;
  }
  if (vpx_codec_dec_init(codec, vp9 ? vpx_codec_vp9_dx() : vpx_codec_vp8_dx(),
                         &config, 0) != VPX_CODEC_OK) {
    free(codec);
    return NULL;
  }
  return codec;
}

static uint8_t matrix_of(vpx_color_space_t space) {
  switch (space) {
    case VPX_CS_BT_709:
      return 1;
    case VPX_CS_BT_601:
      return 6;
    case VPX_CS_SMPTE_170:
      return 6;
    case VPX_CS_SMPTE_240:
      return 7;
    case VPX_CS_BT_2020:
      return 9;
    default:
      return kFluxerMatrixUnspecified;
  }
}

int fluxer_vpx_decoder_decode(vpx_codec_ctx_t *codec, const uint8_t *data,
                              unsigned int len, FluxerPicture *picture) {
  vpx_codec_iter_t iter = NULL;
  const vpx_image_t *image;
  int shown = 0;
  if (vpx_codec_decode(codec, data, len, NULL, 0) != VPX_CODEC_OK) {
    return -1;
  }
  while ((image = vpx_codec_get_frame(codec, &iter)) != NULL) {
    if (image->fmt != VPX_IMG_FMT_I420) {
      return -1;
    }
    for (int plane = 0; plane < 3; plane++) {
      picture->planes[plane] = image->planes[plane];
      picture->strides[plane] = image->stride[plane];
    }
    picture->width = image->d_w;
    picture->height = image->d_h;
    picture->matrix = matrix_of(image->cs);
    picture->full_range = image->range == VPX_CR_FULL_RANGE;
    shown = 1;
  }
  return shown;
}

void fluxer_vpx_decoder_close(vpx_codec_ctx_t *codec) {
  vpx_codec_destroy(codec);
  free(codec);
}

static void set_rates(vpx_codec_enc_cfg_t *config, unsigned int kbps) {
  config->rc_target_bitrate = kbps;
  config->ts_target_bitrate[0] = kbps * kBaseRatePercent / 100;
  config->ts_target_bitrate[1] = kbps;
}

FluxerVpxEncoder *fluxer_vp8_encoder_open(unsigned int width,
                                          unsigned int height,
                                          unsigned int kbps, int screen,
                                          int speed, unsigned int threads,
                                          unsigned int max_intra_percent) {
  FluxerVpxEncoder *encoder = calloc(1, sizeof(*encoder));
  vpx_codec_enc_cfg_t *config;
  if (encoder == NULL) {
    return NULL;
  }
  config = &encoder->config;
  if (vpx_codec_enc_config_default(vpx_codec_vp8_cx(), config, 0) !=
      VPX_CODEC_OK) {
    free(encoder);
    return NULL;
  }
  config->g_w = width;
  config->g_h = height;
  config->g_threads = threads;
  config->g_timebase.num = 1;
  config->g_timebase.den = 1000000;
  config->g_lag_in_frames = 0;
  config->g_error_resilient = VPX_ERROR_RESILIENT_DEFAULT;
  config->g_pass = VPX_RC_ONE_PASS;
  config->rc_end_usage = VPX_CBR;
  config->rc_dropframe_thresh = 10;
  config->rc_resize_allowed = 0;
  config->rc_min_quantizer = 2;
  config->rc_max_quantizer = screen ? 63 : 56;
  config->rc_undershoot_pct = 100;
  config->rc_overshoot_pct = 15;
  config->rc_buf_sz = 1000;
  config->rc_buf_initial_sz = 500;
  config->rc_buf_optimal_sz = 600;
  config->kf_mode = VPX_KF_DISABLED;
  config->ts_number_layers = kLayers;
  config->ts_rate_decimator[0] = 2;
  config->ts_rate_decimator[1] = 1;
  config->ts_periodicity = 2;
  config->ts_layer_id[0] = 0;
  config->ts_layer_id[1] = 1;
  set_rates(config, kbps);
  if (vpx_codec_enc_init(&encoder->codec, vpx_codec_vp8_cx(), config, 0) !=
      VPX_CODEC_OK) {
    free(encoder);
    return NULL;
  }
  vpx_codec_control(&encoder->codec, VP8E_SET_CPUUSED, -speed);
  vpx_codec_control(&encoder->codec, VP8E_SET_STATIC_THRESHOLD,
                    screen ? 100 : 1);
  vpx_codec_control(&encoder->codec, VP8E_SET_SCREEN_CONTENT_MODE,
                    screen ? 2 : 0);
  vpx_codec_control(&encoder->codec, VP8E_SET_NOISE_SENSITIVITY, 0);
  vpx_codec_control(&encoder->codec, VP8E_SET_TOKEN_PARTITIONS,
                    threads > 1 ? VP8_TWO_TOKENPARTITION
                                : VP8_ONE_TOKENPARTITION);
  vpx_codec_control(&encoder->codec, VP8E_SET_MAX_INTRA_BITRATE_PCT,
                    max_intra_percent);
  return encoder;
}

int fluxer_vp8_encoder_set_bitrate(FluxerVpxEncoder *encoder,
                                   unsigned int kbps) {
  set_rates(&encoder->config, kbps);
  return vpx_codec_enc_config_set(&encoder->codec, &encoder->config) ==
         VPX_CODEC_OK;
}

int fluxer_vp8_encoder_encode(FluxerVpxEncoder *encoder,
                              const FluxerPicture *picture, int nv12,
                              int64_t time, unsigned long duration,
                              int keyframe, FluxerUnit *unit) {
  static const vpx_enc_frame_flags_t kFlags[kLayers] = {
      VP8_EFLAG_NO_REF_GF | VP8_EFLAG_NO_REF_ARF | VP8_EFLAG_NO_UPD_GF |
          VP8_EFLAG_NO_UPD_ARF,
      VP8_EFLAG_NO_REF_GF | VP8_EFLAG_NO_REF_ARF | VP8_EFLAG_NO_UPD_LAST |
          VP8_EFLAG_NO_UPD_GF | VP8_EFLAG_NO_UPD_ARF | VP8_EFLAG_NO_UPD_ENTROPY,
  };
  vpx_image_t image;
  vpx_codec_iter_t iter = NULL;
  const vpx_codec_cx_pkt_t *packet;
  vpx_enc_frame_flags_t flags;
  unsigned int layer;
  if (keyframe) {
    encoder->step = 0;
  }
  layer = encoder->step % kLayers;
  flags = keyframe ? VPX_EFLAG_FORCE_KF : kFlags[layer];
  if (vpx_img_wrap(&image, nv12 ? VPX_IMG_FMT_NV12 : VPX_IMG_FMT_I420,
                   picture->width, picture->height, 1,
                   (unsigned char *)picture->planes[0]) == NULL) {
    return -1;
  }
  image.planes[0] = (unsigned char *)picture->planes[0];
  image.planes[1] = (unsigned char *)picture->planes[1];
  image.planes[2] =
      (unsigned char *)(nv12 ? picture->planes[1] + 1 : picture->planes[2]);
  image.stride[0] = (int)picture->strides[0];
  image.stride[1] = (int)picture->strides[1];
  image.stride[2] = (int)(nv12 ? picture->strides[1] : picture->strides[2]);
  vpx_codec_control(&encoder->codec, VP8E_SET_TEMPORAL_LAYER_ID, (int)layer);
  if (vpx_codec_encode(&encoder->codec, &image, time, duration, flags,
                       VPX_DL_REALTIME) != VPX_CODEC_OK) {
    return -1;
  }
  encoder->step++;
  while ((packet = vpx_codec_get_cx_data(&encoder->codec, &iter)) != NULL) {
    if (packet->kind == VPX_CODEC_CX_FRAME_PKT && packet->data.frame.sz > 0) {
      unit->data = packet->data.frame.buf;
      unit->len = packet->data.frame.sz;
      unit->keyframe = (packet->data.frame.flags & VPX_FRAME_IS_KEY) != 0;
      unit->temporal_id = unit->keyframe ? 0 : (uint8_t)layer;
      return 1;
    }
  }
  return 0;
}

void fluxer_vp8_encoder_close(FluxerVpxEncoder *encoder) {
  vpx_codec_destroy(&encoder->codec);
  free(encoder);
}
