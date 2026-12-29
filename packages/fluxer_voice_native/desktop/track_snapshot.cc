#include "track_snapshot.h"

#include <algorithm>
#include <mutex>
#include <utility>

#include "flutter_webrtc.h"
#include "rtc_video_processor.h"

namespace fluxer_voice_native {
namespace {

constexpr int kBytesPerPixel = 4;

}

class TrackSnapshot::Request : public libwebrtc::RTCVideoProcessor {
 public:
  Request(flutter_webrtc_plugin::FlutterWebRTC* webrtc, std::string track_id,
          int max_long_edge, std::function<void()> on_taken, Finished finished)
      : webrtc_(webrtc),
        track_id_(std::move(track_id)),
        max_long_edge_(max_long_edge),
        on_taken_(std::move(on_taken)),
        finished_(std::move(finished)) {}

  bool Attach() { return webrtc_->AddVideoProcessor(track_id_, this); }

  bool taken() {
    std::lock_guard<std::mutex> lock(mutex_);
    return !picture_.pixels.empty();
  }

  void Abandon() {
    std::lock_guard<std::mutex> lock(mutex_);
    abandoned_ = true;
  }

  void Finish() {
    webrtc_->RemoveVideoProcessor(track_id_, this);
    finished_(taken() ? &picture_ : nullptr);
  }

  libwebrtc::scoped_refptr<libwebrtc::RTCVideoFrame> Process(
      libwebrtc::scoped_refptr<libwebrtc::RTCVideoFrame> frame) override {
    if (!taken()) {
      SnapshotPicture picture = Scale(*frame.get());
      std::lock_guard<std::mutex> lock(mutex_);
      picture_ = std::move(picture);
      if (!abandoned_) {
        on_taken_();
      }
    }
    return frame;
  }

 private:
  SnapshotPicture Scale(libwebrtc::RTCVideoFrame& frame) const {
    const double scale =
        std::min(1.0, static_cast<double>(max_long_edge_) /
                          std::max({1, frame.width(), frame.height()}));
    SnapshotPicture picture;
    picture.width = std::max(1, static_cast<int>(frame.width() * scale));
    picture.height = std::max(1, static_cast<int>(frame.height() * scale));
    picture.pixels.resize(static_cast<size_t>(picture.width) * picture.height *
                          kBytesPerPixel);
    frame.ConvertToARGB(libwebrtc::RTCVideoFrame::Type::kABGR,
                        picture.pixels.data(), picture.width * kBytesPerPixel,
                        picture.width, picture.height);
    return picture;
  }

  flutter_webrtc_plugin::FlutterWebRTC* webrtc_;
  const std::string track_id_;
  const int max_long_edge_;
  const std::function<void()> on_taken_;
  const Finished finished_;
  std::mutex mutex_;
  SnapshotPicture picture_;
  bool abandoned_ = false;
};

TrackSnapshot::TrackSnapshot(std::function<void()> on_taken)
    : on_taken_(std::move(on_taken)) {}

TrackSnapshot::~TrackSnapshot() = default;

void TrackSnapshot::Take(flutter_webrtc_plugin::FlutterWebRTC* webrtc,
                         const std::string& track_id, int max_long_edge,
                         Finished finished) {
  Finish();
  if (webrtc == nullptr) {
    finished(nullptr);
    return;
  }
  auto request = std::make_unique<Request>(webrtc, track_id, max_long_edge,
                                           on_taken_, finished);
  if (!request->Attach()) {
    finished(nullptr);
    return;
  }
  request_ = std::move(request);
}

void TrackSnapshot::Deliver() {
  if (request_ != nullptr && request_->taken()) {
    Finish();
  }
}

void TrackSnapshot::Finish() {
  if (const auto request = std::move(request_)) {
    request->Finish();
  }
}

void TrackSnapshot::Abandon() {
  if (Request* request = request_.release()) {
    request->Abandon();
  }
}

}
