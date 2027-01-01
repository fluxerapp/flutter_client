#include "track_captures.h"

#include <utility>

#include "flutter_webrtc.h"
#include "rtc_audio_track.h"
#include "rtc_video_processor.h"

namespace fluxer_voice_native {
namespace {

constexpr int kSampleBits = 16;

}

class TrackCapture : public libwebrtc::RTCVideoProcessor,
                     public libwebrtc::AudioTrackSink {
 public:
  TrackCapture(flutter_webrtc_plugin::FlutterWebRTC* webrtc,
               const VideoApi& api, CaptureHandle* capture,
               std::string track_id)
      : webrtc_(webrtc),
        api_(api),
        capture_(capture),
        track_id_(std::move(track_id)) {}

  ~TrackCapture() override {
    if (audio_.get() != nullptr) {
      audio_->RemoveSink(this);
    }
    webrtc_->RemoveVideoProcessor(track_id_, this);
    api_.stop_capture(capture_);
  }

  bool Attach(const std::string& audio_track_id) {
    if (!webrtc_->AddVideoProcessor(track_id_, this)) {
      return false;
    }
    if (audio_track_id.empty()) {
      return true;
    }
    auto track = webrtc_->MediaTrackForId(audio_track_id);
    if (track.get() != nullptr) {
      audio_ = static_cast<libwebrtc::RTCAudioTrack*>(track.get());
      audio_->AddSink(this);
    }
    return true;
  }

  void Limit(const EncoderLimits& limits) {
    api_.limit_capture(capture_, &limits);
  }

  void Move(uint32_t connection) { api_.move_capture(capture_, connection); }

  libwebrtc::scoped_refptr<libwebrtc::RTCVideoFrame> Process(
      libwebrtc::scoped_refptr<libwebrtc::RTCVideoFrame> frame) override {
    const I420 image = {
        frame->DataY(),   frame->DataU(),   frame->DataV(), frame->StrideY(),
        frame->StrideU(), frame->StrideV(), frame->width(), frame->height(),
    };
    api_.push_frame(capture_, &image);
    return frame;
  }

  void OnData(const void* audio_data, int bits_per_sample, int sample_rate,
              size_t number_of_channels, size_t number_of_frames) override {
    if (audio_data != nullptr && bits_per_sample == kSampleBits &&
        sample_rate > 0) {
      api_.push_audio(capture_, static_cast<const int16_t*>(audio_data),
                      number_of_frames, number_of_channels,
                      static_cast<uint32_t>(sample_rate));
    }
  }

 private:
  flutter_webrtc_plugin::FlutterWebRTC* webrtc_;
  const VideoApi api_;
  CaptureHandle* capture_;
  const std::string track_id_;
  libwebrtc::scoped_refptr<libwebrtc::RTCAudioTrack> audio_;
};

TrackCaptures::TrackCaptures() = default;

TrackCaptures::~TrackCaptures() = default;

bool TrackCaptures::Start(flutter_webrtc_plugin::FlutterWebRTC* webrtc,
                          const VideoApi& api, uint32_t connection,
                          const std::string& track_id,
                          const std::string& audio_track_id,
                          const EncoderLimits& limits) {
  Stop(connection);
  if (webrtc == nullptr) {
    return false;
  }
  CaptureHandle* handle = api.start_capture(api.desktop, connection, &limits);
  if (handle == nullptr) {
    return false;
  }
  auto capture = std::make_unique<TrackCapture>(webrtc, api, handle, track_id);
  if (!capture->Attach(audio_track_id)) {
    return false;
  }
  captures_[connection] = std::move(capture);
  return true;
}

void TrackCaptures::Limit(uint32_t connection, const EncoderLimits& limits) {
  const auto capture = captures_.find(connection);
  if (capture != captures_.end()) {
    capture->second->Limit(limits);
  }
}

void TrackCaptures::Move(uint32_t from, uint32_t to) {
  const auto found = captures_.find(from);
  if (found == captures_.end() || from == to) {
    return;
  }
  auto capture = std::move(found->second);
  captures_.erase(found);
  capture->Move(to);
  captures_[to] = std::move(capture);
}

void TrackCaptures::Stop(uint32_t connection) { captures_.erase(connection); }

void TrackCaptures::StopAll() { captures_.clear(); }

void TrackCaptures::Abandon() {
  for (auto& [connection, capture] : captures_) {
    static_cast<void>(capture.release());
  }
  captures_.clear();
}

}
