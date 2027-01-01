#ifndef FLUXER_VOICE_NATIVE_VIDEO_VIEW_H_
#define FLUXER_VOICE_NATIVE_VIDEO_VIEW_H_

#include <flutter/texture_registrar.h>

#include <cstdint>
#include <memory>
#include <string>

#include "video_api.h"

namespace fluxer_voice_native {

class VideoView {
 public:
  static std::shared_ptr<VideoView> Open(::flutter::TextureRegistrar* textures,
                                         void* adapter, const VideoApi& api,
                                         uint32_t connection,
                                         const std::string& session_id);
  static void Close(std::shared_ptr<VideoView> view);

  VideoView(::flutter::TextureRegistrar* textures, const VideoApi& api,
            ViewHandle* handle);
  ~VideoView();

  VideoView(const VideoView&) = delete;
  VideoView& operator=(const VideoView&) = delete;

  int64_t id() const { return id_; }

 private:
  static void OnChanged(void* context, int64_t id);

  ::flutter::TextureVariant CreateTexture();
  const FlutterDesktopPixelBuffer* Pixels();
  const FlutterDesktopGpuSurfaceDescriptor* Surface();

  ::flutter::TextureRegistrar* textures_;
  const VideoApi api_;
  ViewHandle* handle_;
  FlutterDesktopPixelBuffer pixels_ = {};
  FlutterDesktopGpuSurfaceDescriptor surface_ = {};
  ::flutter::TextureVariant texture_;
  int64_t id_ = -1;
};

}

#endif
