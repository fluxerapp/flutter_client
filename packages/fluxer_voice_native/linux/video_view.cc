#include "video_view.h"

#include <cstring>

struct _FluxerVoiceVideoView {
  FlPixelBufferTexture parent_instance;
  FlTextureRegistrar* textures;
  fluxer_voice_native::VideoApi api;
  fluxer_voice_native::ViewHandle* handle;
};

G_DEFINE_TYPE(FluxerVoiceVideoView, fluxer_voice_video_view,
              fl_pixel_buffer_texture_get_type())

static void on_changed(void* context, int64_t id) {
  FluxerVoiceVideoView* self = FLUXER_VOICE_VIDEO_VIEW(context);
  fl_texture_registrar_mark_texture_frame_available(self->textures,
                                                    FL_TEXTURE(self));
}

static gboolean fluxer_voice_video_view_copy_pixels(
    FlPixelBufferTexture* texture, const uint8_t** out_buffer, uint32_t* width,
    uint32_t* height, GError** error) {
  FluxerVoiceVideoView* self = FLUXER_VOICE_VIDEO_VIEW(texture);
  fluxer_voice_native::PixelBuffer pixels = {};
  if (!self->api.view_pixels(self->handle, &pixels)) {
    g_set_error(error, G_IO_ERROR, G_IO_ERROR_NOT_INITIALIZED,
                "The video is not open");
    return FALSE;
  }
  *out_buffer = pixels.data;
  *width = pixels.width;
  *height = pixels.height;
  return TRUE;
}

static void fluxer_voice_video_view_finalize(GObject* object) {
  FluxerVoiceVideoView* self = FLUXER_VOICE_VIDEO_VIEW(object);
  if (self->handle != nullptr) {
    self->api.free_view(self->handle);
  }
  g_clear_object(&self->textures);
  G_OBJECT_CLASS(fluxer_voice_video_view_parent_class)->finalize(object);
}

static void fluxer_voice_video_view_class_init(
    FluxerVoiceVideoViewClass* klass) {
  G_OBJECT_CLASS(klass)->finalize = fluxer_voice_video_view_finalize;
  FL_PIXEL_BUFFER_TEXTURE_CLASS(klass)->copy_pixels =
      fluxer_voice_video_view_copy_pixels;
}

static void fluxer_voice_video_view_init(FluxerVoiceVideoView* self) {}

FluxerVoiceVideoView* fluxer_voice_video_view_open(
    FlTextureRegistrar* textures, const fluxer_voice_native::VideoApi* api,
    uint32_t connection, const gchar* session_id) {
  g_autoptr(FluxerVoiceVideoView) self = FLUXER_VOICE_VIDEO_VIEW(
      g_object_new(fluxer_voice_video_view_get_type(), nullptr));
  self->textures = FL_TEXTURE_REGISTRAR(g_object_ref(textures));
  self->api = *api;
  self->handle = api->open_view(
      api->desktop, connection, reinterpret_cast<const uint8_t*>(session_id),
      strlen(session_id), nullptr);
  if (self->handle == nullptr ||
      !fl_texture_registrar_register_texture(textures, FL_TEXTURE(self))) {
    return nullptr;
  }
  if (!api->start_view(self->handle, fl_texture_get_id(FL_TEXTURE(self)), self,
                       on_changed)) {
    fl_texture_registrar_unregister_texture(textures, FL_TEXTURE(self));
    return nullptr;
  }
  return FLUXER_VOICE_VIDEO_VIEW(g_steal_pointer(&self));
}

void fluxer_voice_video_view_close(FluxerVoiceVideoView* self) {
  self->api.stop_view(self->handle);
  fl_texture_registrar_unregister_texture(self->textures, FL_TEXTURE(self));
  g_object_unref(self);
}
