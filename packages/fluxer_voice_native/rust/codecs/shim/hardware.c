#include <errno.h>
#include <stdlib.h>
#include <string.h>

#include "libavcodec/avcodec.h"
#include "libavutil/hwcontext.h"
#include "libavutil/log.h"
#include "libavutil/opt.h"
#include "libavutil/pixdesc.h"
#include "picture.h"

enum { kVp8 = 1, kVp9 = 2, kH264 = 3, kH265 = 4, kAv1 = 5 };
enum { kSurfacePool = 4, kBufferMs = 200, kDevices = 2 };

static const enum AVHWDeviceType kDeviceTypes[kDevices] = {
    AV_HWDEVICE_TYPE_CUDA,
    AV_HWDEVICE_TYPE_VAAPI,
};

typedef struct FluxerUnit {
  const uint8_t *data;
  size_t len;
  int64_t time;
  uint32_t keyframe;
} FluxerUnit;

typedef struct FluxerHardwareEncoder {
  AVCodecContext *context;
  AVBufferRef *device;
  AVBufferRef *surfaces;
  AVFrame *host;
  AVFrame *surface;
  AVPacket *packet;
  int changes_rate;
} FluxerHardwareEncoder;

typedef struct FluxerHardwareDecoder {
  AVCodecContext *context;
  AVBufferRef *device;
  AVFrame *surface;
  AVFrame *host;
  AVPacket *packet;
  enum AVPixelFormat format;
} FluxerHardwareDecoder;

static const char *encoder_name(int codec, enum AVHWDeviceType device) {
  const int nvidia = device == AV_HWDEVICE_TYPE_CUDA;
  switch (codec) {
    case kH264:
      return nvidia ? "h264_nvenc" : "h264_vaapi";
    case kH265:
      return nvidia ? "hevc_nvenc" : "hevc_vaapi";
    case kAv1:
      return nvidia ? "av1_nvenc" : "av1_vaapi";
    default:
      return NULL;
  }
}

static enum AVCodecID codec_id(int codec) {
  switch (codec) {
    case kVp8:
      return AV_CODEC_ID_VP8;
    case kVp9:
      return AV_CODEC_ID_VP9;
    case kH264:
      return AV_CODEC_ID_H264;
    case kH265:
      return AV_CODEC_ID_HEVC;
    case kAv1:
      return AV_CODEC_ID_AV1;
    default:
      return AV_CODEC_ID_NONE;
  }
}

static AVBufferRef *open_device(enum AVHWDeviceType type) {
  AVBufferRef *device = NULL;
  av_log_set_level(AV_LOG_QUIET);
  if (av_hwdevice_ctx_create(&device, type, NULL, NULL, 0) < 0) {
    return NULL;
  }
  return device;
}

static void set_rates(AVCodecContext *context, int64_t bitrate) {
  context->bit_rate = bitrate;
  context->rc_max_rate = bitrate;
  context->rc_buffer_size = (int)(bitrate * kBufferMs / 1000);
}

static int set_options(AVCodecContext *context, enum AVHWDeviceType device,
                       int wide) {
  if (device == AV_HWDEVICE_TYPE_CUDA) {
    return av_opt_set(context->priv_data, "preset",
                      wide && context->framerate.num > 60 ? "p2" : "p4", 0) |
           av_opt_set(context->priv_data, "tune", "ull", 0) |
           av_opt_set(context->priv_data, "rc", "cbr", 0) |
           av_opt_set(context->priv_data, "zerolatency", "1", 0) |
           av_opt_set(context->priv_data, "delay", "0", 0) |
           av_opt_set(context->priv_data, "forced-idr", "1", 0) |
           av_opt_set(context->priv_data, "rc-lookahead", "0", 0);
  }
  return av_opt_set(context->priv_data, "rc_mode", "CBR", 0) |
         av_opt_set(context->priv_data, "async_depth", "1", 0);
}

void fluxer_hardware_encoder_close(FluxerHardwareEncoder *encoder) {
  avcodec_free_context(&encoder->context);
  av_packet_free(&encoder->packet);
  av_frame_free(&encoder->surface);
  av_frame_free(&encoder->host);
  av_buffer_unref(&encoder->surfaces);
  av_buffer_unref(&encoder->device);
  free(encoder);
}

static int prepare_surfaces(FluxerHardwareEncoder *encoder,
                            enum AVPixelFormat format, int width, int height) {
  AVHWFramesContext *frames;
  encoder->surfaces = av_hwframe_ctx_alloc(encoder->device);
  if (encoder->surfaces == NULL) {
    return -1;
  }
  frames = (AVHWFramesContext *)encoder->surfaces->data;
  frames->format = format;
  frames->sw_format = AV_PIX_FMT_NV12;
  frames->width = width;
  frames->height = height;
  frames->initial_pool_size = kSurfacePool;
  return av_hwframe_ctx_init(encoder->surfaces);
}

static int configure(FluxerHardwareEncoder *encoder, const AVCodec *codec,
                     enum AVHWDeviceType type, int width, int height,
                     int framerate, int64_t bitrate) {
  AVCodecContext *context;
  encoder->device = open_device(type);
  encoder->context = avcodec_alloc_context3(codec);
  encoder->packet = av_packet_alloc();
  encoder->host = av_frame_alloc();
  encoder->surface = av_frame_alloc();
  if (encoder->device == NULL || encoder->context == NULL ||
      encoder->packet == NULL || encoder->host == NULL ||
      encoder->surface == NULL) {
    return -1;
  }
  context = encoder->context;
  context->width = width;
  context->height = height;
  context->time_base = (AVRational){1, 1000000};
  context->framerate = (AVRational){framerate, 1};
  context->gop_size = 36000;
  context->max_b_frames = 0;
  context->color_range = AVCOL_RANGE_MPEG;
  context->colorspace = AVCOL_SPC_SMPTE170M;
  context->color_primaries = AVCOL_PRI_BT709;
  context->color_trc = AVCOL_TRC_BT709;
  set_rates(context, bitrate);
  if (type == AV_HWDEVICE_TYPE_CUDA) {
    context->pix_fmt = AV_PIX_FMT_NV12;
  } else {
    if (prepare_surfaces(encoder, AV_PIX_FMT_VAAPI, width, height) < 0) {
      return -1;
    }
    context->pix_fmt = AV_PIX_FMT_VAAPI;
    context->hw_frames_ctx = av_buffer_ref(encoder->surfaces);
  }
  encoder->host->format = AV_PIX_FMT_NV12;
  encoder->host->width = width;
  encoder->host->height = height;
  if (av_frame_get_buffer(encoder->host, 0) < 0 ||
      set_options(context, type, width > 2560 || height > 2560) < 0) {
    return -1;
  }
  encoder->changes_rate = type == AV_HWDEVICE_TYPE_CUDA;
  return avcodec_open2(context, codec, NULL);
}

FluxerHardwareEncoder *fluxer_hardware_encoder_open(int codec, int width,
                                                    int height, int framerate,
                                                    int64_t bitrate) {
  for (int index = 0; index < kDevices; index++) {
    const char *name = encoder_name(codec, kDeviceTypes[index]);
    const AVCodec *found = name ? avcodec_find_encoder_by_name(name) : NULL;
    FluxerHardwareEncoder *encoder;
    if (found == NULL) {
      continue;
    }
    encoder = calloc(1, sizeof(*encoder));
    if (encoder == NULL) {
      return NULL;
    }
    if (configure(encoder, found, kDeviceTypes[index], width, height,
                  framerate, bitrate) >= 0) {
      return encoder;
    }
    fluxer_hardware_encoder_close(encoder);
  }
  return NULL;
}

int fluxer_hardware_encoder_set_bitrate(FluxerHardwareEncoder *encoder,
                                        int64_t bitrate) {
  if (!encoder->changes_rate) {
    return 0;
  }
  set_rates(encoder->context, bitrate);
  return 1;
}

static void fill(AVFrame *frame, const FluxerPicture *picture) {
  const uint32_t chroma_width = picture->width / 2;
  for (uint32_t row = 0; row < picture->height; row++) {
    memcpy(frame->data[0] + row * (size_t)frame->linesize[0],
           picture->planes[0] + row * picture->strides[0], picture->width);
  }
  for (uint32_t row = 0; row < picture->height / 2; row++) {
    const uint8_t *blue = picture->planes[1] + row * picture->strides[1];
    const uint8_t *red = picture->planes[2] + row * picture->strides[2];
    uint8_t *pairs = frame->data[1] + row * (size_t)frame->linesize[1];
    for (uint32_t column = 0; column < chroma_width; column++) {
      pairs[column * 2] = blue[column];
      pairs[column * 2 + 1] = red[column];
    }
  }
}

int fluxer_hardware_encoder_send(FluxerHardwareEncoder *encoder,
                                 const FluxerPicture *picture, int64_t time,
                                 int keyframe) {
  AVFrame *frame = encoder->host;
  int status;
  if (av_frame_make_writable(frame) < 0) {
    return -1;
  }
  fill(frame, picture);
  frame->color_range = AVCOL_RANGE_MPEG;
  frame->colorspace = AVCOL_SPC_SMPTE170M;
  if (encoder->surfaces != NULL) {
    av_frame_unref(encoder->surface);
    if (av_hwframe_get_buffer(encoder->surfaces, encoder->surface, 0) < 0 ||
        av_hwframe_transfer_data(encoder->surface, frame, 0) < 0 ||
        av_frame_copy_props(encoder->surface, frame) < 0) {
      return -1;
    }
    frame = encoder->surface;
  }
  frame->pts = time;
  frame->pict_type = keyframe ? AV_PICTURE_TYPE_I : AV_PICTURE_TYPE_NONE;
  status = avcodec_send_frame(encoder->context, frame);
  av_frame_unref(encoder->surface);
  return status < 0 ? -1 : 0;
}

int fluxer_hardware_encoder_receive(FluxerHardwareEncoder *encoder,
                                    FluxerUnit *unit) {
  int status;
  av_packet_unref(encoder->packet);
  status = avcodec_receive_packet(encoder->context, encoder->packet);
  if (status == AVERROR(EAGAIN)) {
    return 0;
  }
  if (status < 0) {
    return -1;
  }
  unit->data = encoder->packet->data;
  unit->len = (size_t)encoder->packet->size;
  unit->time = encoder->packet->pts;
  unit->keyframe = (encoder->packet->flags & AV_PKT_FLAG_KEY) != 0;
  return 1;
}

void fluxer_hardware_decoder_close(FluxerHardwareDecoder *decoder) {
  avcodec_free_context(&decoder->context);
  av_packet_free(&decoder->packet);
  av_frame_free(&decoder->surface);
  av_frame_free(&decoder->host);
  av_buffer_unref(&decoder->device);
  free(decoder);
}

static enum AVPixelFormat choose_format(AVCodecContext *context,
                                        const enum AVPixelFormat *formats) {
  const FluxerHardwareDecoder *decoder = context->opaque;
  for (; *formats != AV_PIX_FMT_NONE; formats++) {
    if (*formats == decoder->format) {
      return *formats;
    }
  }
  return AV_PIX_FMT_NONE;
}

static int accelerates(const AVCodec *codec, enum AVHWDeviceType device,
                       enum AVPixelFormat *format) {
  const AVCodecHWConfig *config;
  for (int index = 0; (config = avcodec_get_hw_config(codec, index)) != NULL;
       index++) {
    if (config->device_type == device &&
        (config->methods & AV_CODEC_HW_CONFIG_METHOD_HW_DEVICE_CTX) != 0) {
      *format = config->pix_fmt;
      return 1;
    }
  }
  return 0;
}

static int configure_decoder(FluxerHardwareDecoder *decoder,
                             const AVCodec *codec, enum AVHWDeviceType type) {
  if (!accelerates(codec, type, &decoder->format)) {
    return -1;
  }
  decoder->device = open_device(type);
  decoder->context = avcodec_alloc_context3(codec);
  decoder->packet = av_packet_alloc();
  decoder->surface = av_frame_alloc();
  decoder->host = av_frame_alloc();
  if (decoder->device == NULL || decoder->context == NULL ||
      decoder->packet == NULL || decoder->surface == NULL ||
      decoder->host == NULL) {
    return -1;
  }
  decoder->context->opaque = decoder;
  decoder->context->get_format = choose_format;
  decoder->context->hw_device_ctx = av_buffer_ref(decoder->device);
  decoder->context->flags |= AV_CODEC_FLAG_LOW_DELAY;
  decoder->context->thread_count = 1;
  return avcodec_open2(decoder->context, codec, NULL);
}

FluxerHardwareDecoder *fluxer_hardware_decoder_open(int codec) {
  const AVCodec *found = avcodec_find_decoder(codec_id(codec));
  if (found == NULL) {
    return NULL;
  }
  for (int index = 0; index < kDevices; index++) {
    FluxerHardwareDecoder *decoder = calloc(1, sizeof(*decoder));
    if (decoder == NULL) {
      return NULL;
    }
    if (configure_decoder(decoder, found, kDeviceTypes[index]) >= 0) {
      return decoder;
    }
    fluxer_hardware_decoder_close(decoder);
  }
  return NULL;
}

int fluxer_hardware_decoder_decode(FluxerHardwareDecoder *decoder,
                                   const uint8_t *data, size_t len, int shown,
                                   FluxerPicture *picture) {
  int decoded = 0;
  if (av_new_packet(decoder->packet, (int)len) < 0) {
    return -1;
  }
  memcpy(decoder->packet->data, data, len);
  if (avcodec_send_packet(decoder->context, decoder->packet) < 0) {
    av_packet_unref(decoder->packet);
    return -1;
  }
  av_packet_unref(decoder->packet);
  for (;;) {
    const int status =
        avcodec_receive_frame(decoder->context, decoder->surface);
    if (status == AVERROR(EAGAIN)) {
      break;
    }
    if (status < 0) {
      return -1;
    }
    av_frame_unref(decoder->host);
    decoder->host->format = AV_PIX_FMT_NV12;
    if (shown &&
        av_hwframe_transfer_data(decoder->host, decoder->surface, 0) < 0) {
      return -1;
    }
    picture->width = (uint32_t)decoder->surface->width;
    picture->height = (uint32_t)decoder->surface->height;
    picture->matrix = (uint8_t)decoder->surface->colorspace;
    picture->full_range = decoder->surface->color_range == AVCOL_RANGE_JPEG;
    av_frame_unref(decoder->surface);
    decoded = 1;
  }
  if (decoded && shown) {
    picture->planes[0] = decoder->host->data[0];
    picture->planes[1] = decoder->host->data[1];
    picture->planes[2] = NULL;
    picture->strides[0] = decoder->host->linesize[0];
    picture->strides[1] = decoder->host->linesize[1];
    picture->strides[2] = 0;
  }
  return decoded;
}
