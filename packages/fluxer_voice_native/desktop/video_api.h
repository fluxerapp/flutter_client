#ifndef FLUXER_VOICE_NATIVE_VIDEO_API_H_
#define FLUXER_VOICE_NATIVE_VIDEO_API_H_

#include <cstddef>
#include <cstdint>

namespace fluxer_voice_native {

struct Desktop;
struct ViewHandle;
struct CaptureHandle;

struct PixelBuffer {
  const uint8_t* data;
  uint32_t width;
  uint32_t height;
};

struct TextureHandle {
  void* handle;
  uint32_t width;
  uint32_t height;
};

struct I420 {
  const uint8_t* y;
  const uint8_t* u;
  const uint8_t* v;
  int32_t y_stride;
  int32_t u_stride;
  int32_t v_stride;
  int32_t width;
  int32_t height;
};

struct EncoderLimits {
  uint32_t max_long_edge;
  uint64_t max_pixels;
  uint32_t max_framerate;
  uint32_t bitrate;
};

struct VideoApi {
  const Desktop* desktop;
  ViewHandle* (*open_view)(const Desktop* desktop, uint32_t connection,
                           const uint8_t* session, size_t session_len,
                           void* adapter);
  bool (*view_has_texture)(const ViewHandle* view);
  bool (*start_view)(const ViewHandle* view, int64_t id, void* context,
                     void (*changed)(void* context, int64_t view));
  bool (*view_pixels)(const ViewHandle* view, PixelBuffer* pixels);
  bool (*view_texture)(const ViewHandle* view, TextureHandle* texture);
  void (*stop_view)(const ViewHandle* view);
  void (*free_view)(ViewHandle* view);
  CaptureHandle* (*start_capture)(const Desktop* desktop, uint32_t connection,
                                  const EncoderLimits* limits);
  void (*push_frame)(const CaptureHandle* capture, const I420* frame);
  void (*push_audio)(const CaptureHandle* capture, const int16_t* samples,
                     size_t frames, size_t channels, uint32_t sample_rate);
  void (*limit_capture)(const CaptureHandle* capture,
                        const EncoderLimits* limits);
  void (*move_capture)(const CaptureHandle* capture, uint32_t connection);
  void (*stop_capture)(CaptureHandle* capture);
};

}

#endif
