#include "include/fluxer_voice_native/fluxer_voice_native_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>
#include <dxgi.h>
#include <wrl/client.h>

#include <map>
#include <memory>
#include <optional>
#include <string>
#include <utility>

#include "host_api.g.h"
#include "track_captures.h"
#include "video_api.h"
#include "video_view.h"
#include "webrtc_instance.h"

namespace fluxer_voice_native {
namespace {

EncoderLimits LimitsOf(const CaptureSettings& settings) {
  EncoderLimits limits = {};
  limits.max_long_edge = static_cast<uint32_t>(settings.max_long_edge());
  limits.max_framerate = static_cast<uint32_t>(settings.max_framerate());
  limits.bitrate = static_cast<uint32_t>(settings.bitrate());
  return limits;
}

FlutterError NotAttached() {
  return FlutterError("engine", "The voice engine is not attached");
}

class FluxerVoiceNativePlugin : public ::flutter::Plugin, public EngineHostApi {
 public:
  explicit FluxerVoiceNativePlugin(
      ::flutter::PluginRegistrarWindows* registrar)
      : registrar_(registrar) {}

  ~FluxerVoiceNativePlugin() override {
    captures_.Abandon();
    Detach();
  }

  ErrorOr<bool> Prepare() override { return true; }

  std::optional<FlutterError> Attach(int64_t engine) override {
    Detach();
    const auto* api = reinterpret_cast<const VideoApi*>(engine);
    if (api == nullptr) {
      return NotAttached();
    }
    api_ = *api;
    return std::nullopt;
  }

  std::optional<FlutterError> Detach() override {
    captures_.StopAll();
    for (auto& [id, view] : views_) {
      VideoView::Close(std::move(view));
    }
    views_.clear();
    api_.reset();
    return std::nullopt;
  }

  void StartAudio(bool speaker,
                  std::function<void(ErrorOr<bool> reply)> result) override {
    result(true);
  }

  void StopAudio(std::function<void(std::optional<FlutterError> reply)> result)
      override {
    result(std::nullopt);
  }

  ErrorOr<int64_t> CreateView(int64_t connection,
                              const std::string& session_id) override {
    if (!api_) {
      return NotAttached();
    }
    Microsoft::WRL::ComPtr<IDXGIAdapter> adapter;
    registrar_->GetGraphicsAdapter(&adapter);
    auto view = VideoView::Open(registrar_->texture_registrar(), adapter.Get(),
                                *api_, static_cast<uint32_t>(connection),
                                session_id);
    if (view == nullptr) {
      return FlutterError("view", "The video could not be opened");
    }
    const int64_t id = view->id();
    views_[id] = std::move(view);
    return id;
  }

  std::optional<FlutterError> DisposeView(int64_t view_id) override {
    const auto view = views_.find(view_id);
    if (view != views_.end()) {
      VideoView::Close(std::move(view->second));
      views_.erase(view);
    }
    return std::nullopt;
  }

  std::optional<FlutterError> StartTrack(
      int64_t connection, const std::string& track_id,
      const CaptureSettings& settings) override {
    if (!api_) {
      return NotAttached();
    }
    const std::string* audio = settings.audio_track_id();
    if (!captures_.Start(FlutterWebRTCPluginSharedInstance(), *api_,
                         static_cast<uint32_t>(connection), track_id,
                         audio == nullptr ? std::string() : *audio,
                         LimitsOf(settings))) {
      return FlutterError("track", "No local track " + track_id);
    }
    return std::nullopt;
  }

  void RequestScreen(
      std::function<void(ErrorOr<bool> reply)> result) override {
    result(true);
  }

  std::optional<FlutterError> StartScreen(
      int64_t connection, const CaptureSettings& settings) override {
    return FlutterError("unsupported", "Windows shares a screen track");
  }

  std::optional<FlutterError> UpdateCapture(
      int64_t connection, const CaptureSettings& settings) override {
    captures_.Limit(static_cast<uint32_t>(connection), LimitsOf(settings));
    return std::nullopt;
  }

  std::optional<FlutterError> MoveCapture(int64_t from, int64_t to) override {
    captures_.Move(static_cast<uint32_t>(from), static_cast<uint32_t>(to));
    return std::nullopt;
  }

  std::optional<FlutterError> StopCapture(int64_t connection) override {
    captures_.Stop(static_cast<uint32_t>(connection));
    return std::nullopt;
  }

 private:
  ::flutter::PluginRegistrarWindows* registrar_;
  std::optional<VideoApi> api_;
  std::map<int64_t, std::shared_ptr<VideoView>> views_;
  TrackCaptures captures_;
};

}
}

void FluxerVoiceNativePluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  auto* windows_registrar =
      ::flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<::flutter::PluginRegistrarWindows>(registrar);
  auto plugin = std::make_unique<fluxer_voice_native::FluxerVoiceNativePlugin>(
      windows_registrar);
  fluxer_voice_native::EngineHostApi::SetUp(windows_registrar->messenger(),
                                            plugin.get());
  windows_registrar->AddPlugin(std::move(plugin));
}
