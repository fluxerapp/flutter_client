#include "deepfilter_engine.h"

#include <algorithm>
#include <cmath>
#include <cstring>
#include <initializer_list>
#include <new>

#include "rnnoise_engine.h"
#include "speex_resampler.h"

#ifdef FNF_ENABLE_DEEPFILTER
#include "fnf_deepfilter.h"
#endif

namespace fluxer_voice {
namespace {

constexpr int kModelRate = 48000;
constexpr int kResamplerQuality = 4;
constexpr int kWarmFrames = 4;
constexpr float kToUnit = 1.0f / 32768.0f;
constexpr float kFromUnit = 32768.0f;

#ifdef FNF_ENABLE_DEEPFILTER
void Resample(SpeexResamplerState* resampler, const float* in, size_t in_frames,
              float* out, size_t out_frames) {
  spx_uint32_t consumed = static_cast<spx_uint32_t>(in_frames);
  spx_uint32_t produced = static_cast<spx_uint32_t>(out_frames);
  speex_resampler_process_float(resampler, 0, in, &consumed, out, &produced);
  if (produced < out_frames) {
    std::memset(out + produced, 0, (out_frames - produced) * sizeof(float));
  }
}

bool ProcessUnit48k(FnfDeepFilter* state, const float* in, float* out) {
  float norm_in[kModelFrames];
  float norm_out[kModelFrames];
  for (size_t i = 0; i < kModelFrames; ++i) {
    norm_in[i] = std::clamp(in[i] * kToUnit, -1.0f, 1.0f);
  }
  const float lsnr = fnf_df_process_frame(state, norm_in, norm_out);
  if (!std::isfinite(lsnr)) {
    return false;
  }
  for (size_t i = 0; i < kModelFrames; ++i) {
    if (!std::isfinite(norm_out[i])) {
      return false;
    }
    out[i] = std::clamp(norm_out[i] * kFromUnit, -32768.0f, 32767.0f);
  }
  return true;
}
#endif

}  // namespace

DeepFilterEngine* DeepFilterEngine::Create(int level) {
#ifndef FNF_ENABLE_DEEPFILTER
  (void)level;
  return nullptr;
#else
  auto* engine = new (std::nothrow) DeepFilterEngine();
  if (engine != nullptr && !engine->Init(level)) {
    delete engine;
    return nullptr;
  }
  return engine;
#endif
}

DeepFilterEngine::~DeepFilterEngine() {
#ifdef FNF_ENABLE_DEEPFILTER
  if (state_ != nullptr) {
    fnf_df_destroy(state_);
  }
#endif
  for (RatePair* pair : {&narrow_, &wide_}) {
    if (pair->up != nullptr) {
      speex_resampler_destroy(pair->up);
    }
    if (pair->down != nullptr) {
      speex_resampler_destroy(pair->down);
    }
  }
}

bool DeepFilterEngine::Init(int level) {
#ifndef FNF_ENABLE_DEEPFILTER
  (void)level;
  return false;
#else
  if (fnf_df_frame_size() != kModelFrames) {
    return false;
  }
  state_ = fnf_df_create_with_level(level);
  narrow_.up =
      speex_resampler_init(1, 16000, kModelRate, kResamplerQuality, nullptr);
  narrow_.down =
      speex_resampler_init(1, kModelRate, 16000, kResamplerQuality, nullptr);
  wide_.up =
      speex_resampler_init(1, 32000, kModelRate, kResamplerQuality, nullptr);
  wide_.down =
      speex_resampler_init(1, kModelRate, 32000, kResamplerQuality, nullptr);
  if (state_ == nullptr || narrow_.up == nullptr || narrow_.down == nullptr ||
      wide_.up == nullptr || wide_.down == nullptr) {
    return false;
  }
  Warm();
  return true;
#endif
}

void DeepFilterEngine::Warm() {
#ifdef FNF_ENABLE_DEEPFILTER
  float samples[kModelFrames];
  float out[kModelFrames];
  for (int frame = 0; frame < kWarmFrames; ++frame) {
    for (size_t i = 0; i < kModelFrames; ++i) {
      samples[i] = i % 2 == 0 ? 500.0f : -500.0f;
    }
    ProcessUnit48k(state_, samples, out);
  }
  Reset();
#endif
}

void DeepFilterEngine::Reset() {
#ifdef FNF_ENABLE_DEEPFILTER
  if (state_ != nullptr) {
    fnf_df_reset(state_);
  }
#endif
  for (RatePair* pair : {&narrow_, &wide_}) {
    if (pair->up != nullptr) {
      speex_resampler_reset_mem(pair->up);
    }
    if (pair->down != nullptr) {
      speex_resampler_reset_mem(pair->down);
    }
  }
}

bool DeepFilterEngine::Process(const float* in, float* out, size_t frames) {
#ifndef FNF_ENABLE_DEEPFILTER
  (void)in;
  (void)out;
  (void)frames;
  return false;
#else
  if (frames == kModelFrames) {
    return ProcessUnit48k(state_, in, out);
  }
  const RatePair& pair = frames == 160 ? narrow_ : wide_;
  float model_in[kModelFrames];
  float model_out[kModelFrames];
  Resample(pair.up, in, frames, model_in, kModelFrames);
  if (!ProcessUnit48k(state_, model_in, model_out)) {
    return false;
  }
  Resample(pair.down, model_out, kModelFrames, out, frames);
  return true;
#endif
}

}  // namespace fluxer_voice
