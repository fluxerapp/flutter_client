#include "video_view.h"

#include <utility>

namespace fluxer_voice_native {

std::shared_ptr<VideoView> VideoView::Open(
    ::flutter::TextureRegistrar* textures, void* adapter, const VideoApi& api,
    uint32_t connection, const std::string& session_id) {
  ViewHandle* handle =
      api.open_view(api.desktop, connection,
                    reinterpret_cast<const uint8_t*>(session_id.data()),
                    session_id.size(), adapter);
  if (handle == nullptr) {
    return nullptr;
  }
  auto view = std::make_shared<VideoView>(textures, api, handle);
  view->id_ = textures->RegisterTexture(&view->texture_);
  if (!api.start_view(handle, view->id_, view.get(), &VideoView::OnChanged)) {
    Close(std::move(view));
    return nullptr;
  }
  return view;
}

void VideoView::Close(std::shared_ptr<VideoView> view) {
  view->api_.stop_view(view->handle_);
  auto* textures = view->textures_;
  const int64_t id = view->id_;
  textures->UnregisterTexture(id, [view = std::move(view)]() {});
}

VideoView::VideoView(::flutter::TextureRegistrar* textures, const VideoApi& api,
                     ViewHandle* handle)
    : textures_(textures),
      api_(api),
      handle_(handle),
      texture_(CreateTexture()) {}

VideoView::~VideoView() { api_.free_view(handle_); }

void VideoView::OnChanged(void* context, int64_t id) {
  static_cast<VideoView*>(context)->textures_->MarkTextureFrameAvailable(id);
}

::flutter::TextureVariant VideoView::CreateTexture() {
  if (api_.view_has_texture(handle_)) {
    return ::flutter::GpuSurfaceTexture(
        kFlutterDesktopGpuSurfaceTypeDxgiSharedHandle,
        [this](size_t width, size_t height) { return Surface(); });
  }
  return ::flutter::PixelBufferTexture(
      [this](size_t width, size_t height) { return Pixels(); });
}

const FlutterDesktopPixelBuffer* VideoView::Pixels() {
  PixelBuffer pixels = {};
  if (!api_.view_pixels(handle_, &pixels)) {
    return nullptr;
  }
  pixels_.buffer = pixels.data;
  pixels_.width = pixels.width;
  pixels_.height = pixels.height;
  return &pixels_;
}

const FlutterDesktopGpuSurfaceDescriptor* VideoView::Surface() {
  TextureHandle texture = {};
  if (!api_.view_texture(handle_, &texture)) {
    return nullptr;
  }
  surface_.struct_size = sizeof(surface_);
  surface_.handle = texture.handle;
  surface_.width = texture.width;
  surface_.height = texture.height;
  surface_.visible_width = texture.width;
  surface_.visible_height = texture.height;
  surface_.format = kFlutterDesktopPixelFormatBGRA8888;
  return &surface_;
}

}
