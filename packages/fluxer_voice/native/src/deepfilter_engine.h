#ifndef FLUXER_VOICE_DEEPFILTER_ENGINE_H_
#define FLUXER_VOICE_DEEPFILTER_ENGINE_H_

#include <cstddef>

struct FnfDeepFilter;
struct SpeexResamplerState_;

namespace fluxer_voice {

class DeepFilterEngine {
 public:
  static DeepFilterEngine* Create(int level = 2);

  DeepFilterEngine(const DeepFilterEngine&) = delete;
  DeepFilterEngine& operator=(const DeepFilterEngine&) = delete;

  void Reset();

  bool Process(const float* in, float* out, size_t frames);

 private:
  struct RatePair {
    SpeexResamplerState_* up = nullptr;
    SpeexResamplerState_* down = nullptr;
  };

  DeepFilterEngine() = default;
  ~DeepFilterEngine();

  bool Init(int level);

  void Warm();

  FnfDeepFilter* state_ = nullptr;
  RatePair narrow_;
  RatePair wide_;
};

}  // namespace fluxer_voice

#endif
