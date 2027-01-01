#ifndef FLUXER_PICTURE_H_
#define FLUXER_PICTURE_H_

#include <stddef.h>
#include <stdint.h>

typedef struct FluxerPicture {
  const uint8_t *planes[3];
  ptrdiff_t strides[3];
  uint32_t width;
  uint32_t height;
  uint8_t matrix;
  uint8_t full_range;
} FluxerPicture;

enum { kFluxerMatrixUnspecified = 2 };

#endif
