#ifndef FLUXER_VOICE_NATIVE_TRACK_SNAPSHOT_H_
#define FLUXER_VOICE_NATIVE_TRACK_SNAPSHOT_H_

#include <cstdint>
#include <functional>
#include <memory>
#include <string>
#include <vector>

namespace flutter_webrtc_plugin {
class FlutterWebRTC;
}

namespace fluxer_voice_native {

struct SnapshotPicture {
  int width = 0;
  int height = 0;
  std::vector<uint8_t> pixels;
};

class TrackSnapshot {
 public:
  using Finished = std::function<void(const SnapshotPicture* picture)>;

  explicit TrackSnapshot(std::function<void()> on_taken);
  ~TrackSnapshot();

  TrackSnapshot(const TrackSnapshot&) = delete;
  TrackSnapshot& operator=(const TrackSnapshot&) = delete;

  void Take(flutter_webrtc_plugin::FlutterWebRTC* webrtc,
            const std::string& track_id, int max_long_edge, Finished finished);
  void Deliver();
  void Abandon();

 private:
  class Request;

  void Finish();

  const std::function<void()> on_taken_;
  std::unique_ptr<Request> request_;
};

}

#endif
