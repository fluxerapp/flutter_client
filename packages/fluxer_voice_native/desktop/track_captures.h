#ifndef FLUXER_VOICE_NATIVE_TRACK_CAPTURES_H_
#define FLUXER_VOICE_NATIVE_TRACK_CAPTURES_H_

#include <cstdint>
#include <map>
#include <memory>
#include <string>

#include "video_api.h"

namespace flutter_webrtc_plugin {
class FlutterWebRTC;
}

namespace fluxer_voice_native {

class TrackCapture;

class TrackCaptures {
 public:
  TrackCaptures();
  ~TrackCaptures();

  TrackCaptures(const TrackCaptures&) = delete;
  TrackCaptures& operator=(const TrackCaptures&) = delete;

  bool Start(flutter_webrtc_plugin::FlutterWebRTC* webrtc, const VideoApi& api,
             uint32_t connection, const std::string& track_id,
             const std::string& audio_track_id, const EncoderLimits& limits);
  void Limit(uint32_t connection, const EncoderLimits& limits);
  void Move(uint32_t from, uint32_t to);
  void Stop(uint32_t connection);
  void StopAll();
  void Abandon();

 private:
  std::map<uint32_t, std::unique_ptr<TrackCapture>> captures_;
};

}

#endif
