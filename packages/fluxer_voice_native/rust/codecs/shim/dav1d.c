#include <errno.h>
#include <stdlib.h>
#include <string.h>

#include "dav1d/dav1d.h"
#include "picture.h"

typedef struct FluxerAv1Decoder {
  Dav1dContext *context;
  Dav1dPicture picture;
} FluxerAv1Decoder;

FluxerAv1Decoder *fluxer_av1_decoder_open(int threads) {
  FluxerAv1Decoder *decoder = calloc(1, sizeof(*decoder));
  Dav1dSettings settings;
  if (decoder == NULL) {
    return NULL;
  }
  dav1d_default_settings(&settings);
  settings.n_threads = threads;
  settings.max_frame_delay = 1;
  settings.all_layers = 0;
  settings.frame_size_limit = 8192 * 8192;
  if (dav1d_open(&decoder->context, &settings) < 0) {
    free(decoder);
    return NULL;
  }
  return decoder;
}

static int take_picture(FluxerAv1Decoder *decoder) {
  Dav1dPicture next = {0};
  const int status = dav1d_get_picture(decoder->context, &next);
  if (status == DAV1D_ERR(EAGAIN)) {
    return 0;
  }
  if (status < 0) {
    return -1;
  }
  dav1d_picture_unref(&decoder->picture);
  decoder->picture = next;
  return 1;
}

int fluxer_av1_decoder_decode(FluxerAv1Decoder *decoder, const uint8_t *bytes,
                              size_t len, FluxerPicture *picture) {
  Dav1dData data = {0};
  uint8_t *copy;
  int shown = 0;
  dav1d_picture_unref(&decoder->picture);
  copy = dav1d_data_create(&data, len);
  if (copy == NULL) {
    return -1;
  }
  memcpy(copy, bytes, len);
  while (data.sz > 0) {
    const int sent = dav1d_send_data(decoder->context, &data);
    int taken;
    if (sent < 0 && sent != DAV1D_ERR(EAGAIN)) {
      dav1d_data_unref(&data);
      return -1;
    }
    taken = take_picture(decoder);
    if (taken < 0 || (taken == 0 && sent < 0)) {
      dav1d_data_unref(&data);
      return -1;
    }
    shown |= taken;
  }
  for (;;) {
    const int taken = take_picture(decoder);
    if (taken < 0) {
      return -1;
    }
    if (taken == 0) {
      break;
    }
    shown = 1;
  }
  if (!shown) {
    return 0;
  }
  if (decoder->picture.p.layout != DAV1D_PIXEL_LAYOUT_I420 ||
      decoder->picture.p.bpc != 8) {
    return -1;
  }
  for (int plane = 0; plane < 3; plane++) {
    picture->planes[plane] = decoder->picture.data[plane];
    picture->strides[plane] = decoder->picture.stride[plane != 0];
  }
  picture->width = (uint32_t)decoder->picture.p.w;
  picture->height = (uint32_t)decoder->picture.p.h;
  picture->matrix = (uint8_t)decoder->picture.seq_hdr->mtrx;
  picture->full_range = (uint8_t)decoder->picture.seq_hdr->color_range;
  return 1;
}

void fluxer_av1_decoder_close(FluxerAv1Decoder *decoder) {
  dav1d_picture_unref(&decoder->picture);
  dav1d_close(&decoder->context);
  free(decoder);
}
