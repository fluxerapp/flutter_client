#include "include/fluxer_voice_native/fluxer_voice_native_plugin.h"

#include <cstdint>
#include <map>
#include <memory>
#include <optional>
#include <string>

#include "host_api.g.h"
#include "track_captures.h"
#include "track_snapshot.h"
#include "video_api.h"
#include "video_view.h"
#include "webrtc_instance.h"

namespace {

using fluxer_voice_native::EncoderLimits;
using fluxer_voice_native::SnapshotPicture;
using fluxer_voice_native::TrackCaptures;
using fluxer_voice_native::TrackSnapshot;
using fluxer_voice_native::VideoApi;

constexpr char kNotAttached[] = "The voice engine is not attached";

class Plugin {
 public:
  explicit Plugin(FlTextureRegistrar* registrar)
      : textures(FL_TEXTURE_REGISTRAR(g_object_ref(registrar))),
        snapshot(std::make_shared<TrackSnapshot>([this] { WakeSnapshot(); })) {}

  ~Plugin() {
    captures.Abandon();
    snapshot->Abandon();
    Detach();
    g_object_unref(textures);
  }

  Plugin(const Plugin&) = delete;
  Plugin& operator=(const Plugin&) = delete;

  void Detach() {
    captures.StopAll();
    for (const auto& [id, view] : views) {
      fluxer_voice_video_view_close(view);
    }
    views.clear();
    api.reset();
  }

  FlTextureRegistrar* const textures;
  std::optional<VideoApi> api;
  std::map<int64_t, FluxerVoiceVideoView*> views;
  TrackCaptures captures;
  const std::shared_ptr<TrackSnapshot> snapshot;

 private:
  void WakeSnapshot() {
    g_idle_add_full(
        G_PRIORITY_DEFAULT,
        [](gpointer data) -> gboolean {
          const auto waiting =
              static_cast<std::weak_ptr<TrackSnapshot>*>(data)->lock();
          if (waiting != nullptr) {
            waiting->Deliver();
          }
          return G_SOURCE_REMOVE;
        },
        new std::weak_ptr<TrackSnapshot>(snapshot),
        [](gpointer data) {
          delete static_cast<std::weak_ptr<TrackSnapshot>*>(data);
        });
  }
};

Plugin* plugin_of(gpointer user_data) {
  return static_cast<Plugin*>(user_data);
}

EncoderLimits limits_of(FluxerVoiceNativeCaptureSettings* settings) {
  EncoderLimits limits = {};
  limits.max_long_edge = static_cast<uint32_t>(
      fluxer_voice_native_capture_settings_get_max_long_edge(settings));
  limits.max_framerate = static_cast<uint32_t>(
      fluxer_voice_native_capture_settings_get_max_framerate(settings));
  limits.bitrate = static_cast<uint32_t>(
      fluxer_voice_native_capture_settings_get_bitrate(settings));
  return limits;
}

}

static FluxerVoiceNativeEngineHostApiPrepareResponse* handle_prepare(
    gpointer user_data) {
  return fluxer_voice_native_engine_host_api_prepare_response_new(TRUE);
}

static void handle_video_codecs(
    FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  g_autoptr(FlValue) codecs = fl_value_new_list();
  fluxer_voice_native_engine_host_api_respond_video_codecs(response, codecs);
}

static FluxerVoiceNativeEngineHostApiAttachResponse* handle_attach(
    int64_t engine, gpointer user_data) {
  Plugin* plugin = plugin_of(user_data);
  plugin->Detach();
  const auto* api = reinterpret_cast<const VideoApi*>(engine);
  if (api == nullptr) {
    return fluxer_voice_native_engine_host_api_attach_response_new_error(
        "engine", kNotAttached, nullptr);
  }
  plugin->api = *api;
  return fluxer_voice_native_engine_host_api_attach_response_new();
}

static FluxerVoiceNativeEngineHostApiDetachResponse* handle_detach(
    gpointer user_data) {
  plugin_of(user_data)->Detach();
  return fluxer_voice_native_engine_host_api_detach_response_new();
}

static void handle_start_audio(
    gboolean speaker, FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  fluxer_voice_native_engine_host_api_respond_start_audio(response, TRUE);
}

static void handle_stop_audio(
    FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  fluxer_voice_native_engine_host_api_respond_stop_audio(response);
}

static FluxerVoiceNativeEngineHostApiCreateViewResponse* handle_create_view(
    int64_t connection, const gchar* session_id, gpointer user_data) {
  Plugin* plugin = plugin_of(user_data);
  if (!plugin->api) {
    return fluxer_voice_native_engine_host_api_create_view_response_new_error(
        "engine", kNotAttached, nullptr);
  }
  FluxerVoiceVideoView* view = fluxer_voice_video_view_open(
      plugin->textures, &*plugin->api, static_cast<uint32_t>(connection),
      session_id);
  if (view == nullptr) {
    return fluxer_voice_native_engine_host_api_create_view_response_new_error(
        "view", "The video could not be opened", nullptr);
  }
  const int64_t id = fl_texture_get_id(FL_TEXTURE(view));
  plugin->views[id] = view;
  return fluxer_voice_native_engine_host_api_create_view_response_new(id);
}

static FluxerVoiceNativeEngineHostApiDisposeViewResponse* handle_dispose_view(
    int64_t view_id, gpointer user_data) {
  Plugin* plugin = plugin_of(user_data);
  const auto view = plugin->views.find(view_id);
  if (view != plugin->views.end()) {
    fluxer_voice_video_view_close(view->second);
    plugin->views.erase(view);
  }
  return fluxer_voice_native_engine_host_api_dispose_view_response_new();
}

static FluxerVoiceNativeEngineHostApiStartTrackResponse* handle_start_track(
    int64_t connection, const gchar* track_id,
    FluxerVoiceNativeCaptureSettings* settings, gpointer user_data) {
  Plugin* plugin = plugin_of(user_data);
  if (!plugin->api) {
    return fluxer_voice_native_engine_host_api_start_track_response_new_error(
        "engine", kNotAttached, nullptr);
  }
  const gchar* audio =
      fluxer_voice_native_capture_settings_get_audio_track_id(settings);
  if (!plugin->captures.Start(
          flutter_webrtc_plugin_get_shared_instance(), *plugin->api,
          static_cast<uint32_t>(connection), track_id,
          audio == nullptr ? std::string() : std::string(audio),
          limits_of(settings))) {
    const std::string message = std::string("No local track ") + track_id;
    return fluxer_voice_native_engine_host_api_start_track_response_new_error(
        "track", message.c_str(), nullptr);
  }
  return fluxer_voice_native_engine_host_api_start_track_response_new();
}

static void handle_request_screen(
    FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  fluxer_voice_native_engine_host_api_respond_request_screen(response, TRUE);
}

static FluxerVoiceNativeEngineHostApiStartScreenResponse* handle_start_screen(
    int64_t connection, FluxerVoiceNativeCaptureSettings* settings,
    gpointer user_data) {
  return fluxer_voice_native_engine_host_api_start_screen_response_new_error(
      "unsupported", "Linux shares a screen track", nullptr);
}

static FluxerVoiceNativeEngineHostApiUpdateCaptureResponse*
handle_update_capture(int64_t connection,
                      FluxerVoiceNativeCaptureSettings* settings,
                      gpointer user_data) {
  plugin_of(user_data)->captures.Limit(static_cast<uint32_t>(connection),
                                       limits_of(settings));
  return fluxer_voice_native_engine_host_api_update_capture_response_new();
}

static FluxerVoiceNativeEngineHostApiMoveCaptureResponse* handle_move_capture(
    int64_t from, int64_t to, gpointer user_data) {
  plugin_of(user_data)->captures.Move(static_cast<uint32_t>(from),
                                      static_cast<uint32_t>(to));
  return fluxer_voice_native_engine_host_api_move_capture_response_new();
}

static FluxerVoiceNativeEngineHostApiStopCaptureResponse* handle_stop_capture(
    int64_t connection, gpointer user_data) {
  plugin_of(user_data)->captures.Stop(static_cast<uint32_t>(connection));
  return fluxer_voice_native_engine_host_api_stop_capture_response_new();
}

static void handle_snapshot_track(
    const gchar* track_id, int64_t max_long_edge,
    FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  g_object_ref(response);
  plugin_of(user_data)->snapshot->Take(
      flutter_webrtc_plugin_get_shared_instance(), track_id,
      static_cast<int>(max_long_edge),
      [response](const SnapshotPicture* picture) {
        g_autoptr(FluxerVoiceNativeEngineHostApiResponseHandle) handle =
            response;
        g_autoptr(FluxerVoiceNativeVideoSnapshot) snapshot =
            picture == nullptr
                ? nullptr
                : fluxer_voice_native_video_snapshot_new(
                      picture->width, picture->height, 0,
                      picture->pixels.data(), picture->pixels.size());
        fluxer_voice_native_engine_host_api_respond_snapshot_track(handle,
                                                                   snapshot);
      });
}

static void handle_snapshot_screen(
    int64_t connection, int64_t max_long_edge,
    FluxerVoiceNativeEngineHostApiResponseHandle* response,
    gpointer user_data) {
  fluxer_voice_native_engine_host_api_respond_snapshot_screen(response,
                                                              nullptr);
}

static FluxerVoiceNativeEngineHostApiVTable host_api_vtable = {
    .prepare = handle_prepare,
    .video_codecs = handle_video_codecs,
    .attach = handle_attach,
    .detach = handle_detach,
    .start_audio = handle_start_audio,
    .stop_audio = handle_stop_audio,
    .create_view = handle_create_view,
    .dispose_view = handle_dispose_view,
    .start_track = handle_start_track,
    .request_screen = handle_request_screen,
    .start_screen = handle_start_screen,
    .update_capture = handle_update_capture,
    .move_capture = handle_move_capture,
    .stop_capture = handle_stop_capture,
    .snapshot_track = handle_snapshot_track,
    .snapshot_screen = handle_snapshot_screen,
};

void fluxer_voice_native_plugin_register_with_registrar(
    FlPluginRegistrar* registrar) {
  fluxer_voice_native_engine_host_api_set_method_handlers(
      fl_plugin_registrar_get_messenger(registrar), nullptr, &host_api_vtable,
      new Plugin(fl_plugin_registrar_get_texture_registrar(registrar)),
      [](gpointer user_data) { delete plugin_of(user_data); });
}
