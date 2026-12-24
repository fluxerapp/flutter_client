#include <atomic>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <random>
#include <thread>
#include <utility>
#include <vector>

#include "fluxer_noise_filter.h"

namespace {

std::atomic<bool> g_forbid_allocation{false};
std::atomic<int> g_allocations{0};
int g_failures = 0;

#define CHECK(condition)                                            \
  do {                                                              \
    if (!(condition)) {                                             \
      std::printf("FAIL %s:%d %s\n", __func__, __LINE__, #condition); \
      ++g_failures;                                                 \
    }                                                               \
  } while (0)

#if defined(__APPLE__) && !defined(FNF_NO_MALLOC_HOOK)
extern "C" {
typedef void(malloc_logger_t)(uint32_t, uintptr_t, uintptr_t, uintptr_t,
                              uintptr_t, uint32_t);
extern malloc_logger_t* malloc_logger;
}

void OnMalloc(uint32_t, uintptr_t, uintptr_t, uintptr_t, uintptr_t, uint32_t) {
  if (g_forbid_allocation) {
    g_allocations.fetch_add(1);
  }
}

void InstallMallocHook() { malloc_logger = OnMalloc; }
void RemoveMallocHook() { malloc_logger = nullptr; }
#else
void InstallMallocHook() {}
void RemoveMallocHook() {}
#endif

double Rms(const std::vector<float>& samples, size_t from) {
  double energy = 0;
  for (size_t i = from; i < samples.size(); ++i) {
    energy += static_cast<double>(samples[i]) * samples[i];
  }
  return std::sqrt(energy / static_cast<double>(samples.size() - from));
}

double Db(double ratio) { return 20.0 * std::log10(ratio); }

std::vector<float> Noise(size_t count, float amplitude, unsigned seed) {
  std::mt19937 generator(seed);
  std::normal_distribution<float> distribution(0.0f, amplitude);
  std::vector<float> samples(count);
  for (float& sample : samples) {
    sample = distribution(generator);
  }
  return samples;
}

std::vector<float> Voice(size_t count, int rate, float amplitude) {
  std::vector<float> samples(count);
  double phase = 0;
  for (size_t i = 0; i < count; ++i) {
    const double t = static_cast<double>(i) / rate;
    const double pitch = 120.0 + 12.0 * std::sin(2 * M_PI * 3.0 * t);
    phase += 2 * M_PI * pitch / rate;
    const double envelope = 0.55 + 0.45 * std::sin(2 * M_PI * 4.0 * t);
    double value = 0;
    for (int harmonic = 1; harmonic <= 25; ++harmonic) {
      const double frequency = harmonic * pitch;
      if (frequency > rate * 0.45) {
        break;
      }
      const double formants =
          std::exp(-std::pow((frequency - 600) / 250, 2)) +
          0.6 * std::exp(-std::pow((frequency - 1400) / 300, 2)) +
          0.3 * std::exp(-std::pow((frequency - 2500) / 350, 2)) + 0.05;
      value += formants * std::sin(harmonic * phase);
    }
    samples[i] = static_cast<float>(amplitude * envelope * value);
  }
  return samples;
}

std::vector<float> KeyboardClicks(size_t count, int rate, float amplitude,
                                  unsigned seed) {
  std::mt19937 generator(seed);
  std::normal_distribution<float> distribution(0.0f, 1.0f);
  std::vector<float> samples(count, 0.0f);
  const size_t stride = static_cast<size_t>(rate) / 6;  // 6 keystrokes/sec
  const size_t burst = static_cast<size_t>(rate) / 50;  // 20ms mechanical click
  for (size_t pos = stride / 2; pos + burst < count; pos += stride) {
    for (size_t j = 0; j < burst; ++j) {
      const double t = static_cast<double>(j) / rate;
      const double env = std::exp(-t * 220.0);
      const double clack = 0.55 * distribution(generator) +
                           0.30 * std::sin(2.0 * M_PI * 1850.0 * t) +
                           0.15 * std::sin(2.0 * M_PI * 3400.0 * t);
      samples[pos + j] = static_cast<float>(amplitude * env * clack);
    }
  }
  return samples;
}

void Run(std::vector<float>& samples, size_t frames) {
  for (size_t i = 0; i + frames <= samples.size(); i += frames) {
    fnf_process(samples.data() + i, frames);
  }
}

void Drain(size_t frames) {
  std::vector<float> silence(frames * 20, 0.0f);
  Run(silence, frames);
}

void TestNoneIsBitExact() {
  fnf_set_backend(FNF_BACKEND_NONE);
  Drain(480);
  std::vector<float> samples = Noise(48000, 1000.0f, 1);
  const std::vector<float> original = samples;
  Run(samples, 480);
  CHECK(std::memcmp(samples.data(), original.data(),
                    samples.size() * sizeof(float)) == 0);
}

void TestRnnoiseReducesNoise(int rate) {
  const size_t frames = static_cast<size_t>(rate) / 100;
  CHECK(fnf_set_backend(FNF_BACKEND_RNNOISE) == 1);
  Drain(frames);
  std::vector<float> samples = Noise(static_cast<size_t>(rate) * 4, 600.0f, 2);
  const double before = Rms(samples, samples.size() / 2);
  Run(samples, frames);
  const double after = Rms(samples, samples.size() / 2);
  std::printf("rnnoise %d Hz white noise: %.1f dB\n", rate, Db(after / before));
  CHECK(Db(after / before) < -20.0);
}

void TestRnnoiseKeepsVoice(int rate) {
  const size_t frames = static_cast<size_t>(rate) / 100;
  CHECK(fnf_set_backend(FNF_BACKEND_RNNOISE) == 1);
  Drain(frames);
  std::vector<float> samples =
      Voice(static_cast<size_t>(rate) * 4, rate, 4000.0f);
  const double before = Rms(samples, samples.size() / 2);
  Run(samples, frames);
  const double after = Rms(samples, samples.size() / 2);
  std::printf("rnnoise %d Hz voice: %.1f dB\n", rate, Db(after / before));
  CHECK(Db(after / before) > -6.0);
  CHECK(Db(after / before) < 3.0);
}

void TestGate() {
  CHECK(fnf_set_backend(FNF_BACKEND_GATE) == 1);
  Drain(480);
  std::vector<float> quiet = Noise(48000, 100.0f, 3);
  Run(quiet, 480);
  CHECK(Rms(quiet, 4800) == 0.0);
  std::vector<float> loud = Noise(48000, 2000.0f, 4);
  const double before = Rms(loud, 4800);
  Run(loud, 480);
  CHECK(std::fabs(Db(Rms(loud, 4800) / before)) < 0.1);
  std::vector<float> between = Noise(48000, 200.0f, 5);
  const double held = Rms(between, 4800);
  Run(between, 480);
  CHECK(std::fabs(Db(Rms(between, 4800) / held)) < 0.1);
  int open_frames = 0;
  for (int i = 0; i < 60; ++i) {
    std::vector<float> frame = Noise(480, 100.0f, 100 + i);
    fnf_process(frame.data(), 480);
    if (Rms(frame, 240) > 0.0) {
      ++open_frames;
    }
  }
  std::printf("gate hold: %d0 ms\n", open_frames);
  CHECK(open_frames >= 18 && open_frames <= 21);
}

void TestSwitchIsClickFree() {
  fnf_set_backend(FNF_BACKEND_NONE);
  Drain(480);
  std::vector<float> samples(48000);
  for (size_t i = 0; i < samples.size(); ++i) {
    samples[i] = 8000.0f * std::sin(2 * M_PI * 200.0 * i / 48000.0);
  }
  float worst = 0;
  float previous = 0;
  const int order[] = {FNF_BACKEND_RNNOISE, FNF_BACKEND_GATE, FNF_BACKEND_NONE};
  for (size_t i = 0; i < samples.size(); i += 480) {
    if ((i / 480) % 10 == 5) {
      fnf_set_backend(order[(i / 4800) % 3]);
    }
    fnf_process(samples.data() + i, 480);
    for (size_t j = 0; j < 480; ++j) {
      worst = std::fmax(worst, std::fabs(samples[i + j] - previous));
      previous = samples[i + j];
    }
  }
  std::printf("largest step while switching: %.0f (tone alone: %.0f)\n", worst,
              8000.0 * 2 * M_PI * 200.0 / 48000.0);
  CHECK(worst < 900.0f);
}

void TestRecoversFromInvalidInput() {
  fnf_set_backend(FNF_BACKEND_RNNOISE);
  Drain(480);
  std::vector<float> bad(480, std::numeric_limits<float>::quiet_NaN());
  bad[3] = std::numeric_limits<float>::infinity();
  fnf_process(bad.data(), 480);
  for (float sample : bad) {
    CHECK(std::isfinite(sample));
  }
  std::vector<float> huge(480, 1e30f);
  for (int i = 0; i < 5; ++i) {
    std::vector<float> copy = huge;
    fnf_process(copy.data(), 480);
  }
  std::vector<float> samples = Noise(48000 * 3, 600.0f, 6);
  const double before = Rms(samples, 96000);
  Run(samples, 480);
  CHECK(std::isfinite(Rms(samples, 96000)));
  CHECK(Db(Rms(samples, 96000) / before) < -15.0);
}

void TestUnsupportedSizesBypass() {
  fnf_set_backend(FNF_BACKEND_RNNOISE);
  Drain(480);
  fnf_stats before;
  fnf_get_stats(&before);
  std::vector<float> samples = Noise(441, 500.0f, 7);
  const std::vector<float> original = samples;
  fnf_process(samples.data(), 441);
  CHECK(std::memcmp(samples.data(), original.data(), 441 * sizeof(float)) == 0);
  fnf_stats after;
  fnf_get_stats(&after);
  CHECK(after.bypassed_frames == before.bypassed_frames + 1);
  fnf_process(nullptr, 480);
  CHECK(fnf_set_backend(99) == 0);
  CHECK(fnf_set_backend(-1) == 0);
}

void TestNoAllocationWhileProcessing() {
  fnf_set_backend(FNF_BACKEND_RNNOISE);
  std::vector<float> buffer(480, 100.0f);
  InstallMallocHook();
#if defined(__APPLE__) && !defined(FNF_NO_MALLOC_HOOK)
  g_forbid_allocation = true;
  void* volatile probe = std::malloc(64);
  std::free(probe);
  g_forbid_allocation = false;
  CHECK(g_allocations.exchange(0) > 0);
#endif
  for (int round = 0; round < 60; ++round) {
    fnf_set_backend(round % 3);
    const size_t frames = round % 2 == 0 ? 480 : (round % 4 == 1 ? 160 : 320);
    g_forbid_allocation = true;
    for (int i = 0; i < 10; ++i) {
      fnf_process(buffer.data(), frames);
    }
    g_forbid_allocation = false;
  }
  RemoveMallocHook();
  CHECK(g_allocations.load() == 0);
}

void TestConcurrentSwitching() {
  std::atomic<bool> stop{false};
  std::thread audio([&] {
    std::vector<float> buffer(480);
    while (!stop.load()) {
      fnf_process(buffer.data(), 480);
    }
  });
  for (int i = 0; i < 3000; ++i) {
    fnf_set_backend(i % 3);
    fnf_stats stats;
    fnf_get_stats(&stats);
    if (i % 100 == 0) {
      fnf_reset_stats();
    }
    std::this_thread::yield();
  }
  stop.store(true);
  audio.join();
}

void Benchmark(int backend, const char* name, int rate) {
  const size_t frames = static_cast<size_t>(rate) / 100;
  fnf_set_backend(backend);
  Drain(frames);
  fnf_reset_stats();
  std::vector<float> samples =
      Voice(static_cast<size_t>(rate) * 10, rate, 4000.0f);
  Run(samples, frames);
  fnf_stats stats;
  fnf_get_stats(&stats);
  std::printf("bench %-8s %5d Hz: avg %.1f us, max %.1f us, backend %d\n", name,
              stats.sample_rate, stats.average_ns / 1000.0,
              stats.max_ns / 1000.0, stats.backend);
}

void TestKeyboardComparison() {
  for (const auto& entry :
       {std::pair<int, const char*>{FNF_BACKEND_RNNOISE, "rnnoise"},
        std::pair<int, const char*>{FNF_BACKEND_DEEPFILTER_LIGHT, "df_light"},
        std::pair<int, const char*>{FNF_BACKEND_DEEPFILTER_BALANCED,
                                    "df_bal"},
        std::pair<int, const char*>{FNF_BACKEND_DEEPFILTER, "df_max"}}) {
    if (fnf_set_backend(entry.first) != 1) {
      continue;
    }
    Drain(480);
    std::vector<float> clicks = KeyboardClicks(48000 * 4, 48000, 4500.0f, 11);
    const double before = Rms(clicks, 48000);
    Run(clicks, 480);
    const double after = Rms(clicks, 48000);
    std::printf("%-10s 48000 Hz keyboard clicks: %.1f dB\n", entry.second,
                Db((after + 1e-6) / before));
    if (entry.first == FNF_BACKEND_DEEPFILTER ||
        entry.first == FNF_BACKEND_DEEPFILTER_BALANCED) {
      CHECK(Db((after + 1e-6) / before) < -20.0);
    } else if (entry.first == FNF_BACKEND_DEEPFILTER_LIGHT) {
      CHECK(Db((after + 1e-6) / before) < -12.0);
    }
  }
}

void TestDeepFilterIfEnabled() {
#ifdef FNF_ENABLE_DEEPFILTER
  for (int rate : {48000, 32000, 16000}) {
    const size_t frames = static_cast<size_t>(rate) / 100;
    CHECK(fnf_set_backend(FNF_BACKEND_DEEPFILTER) == 1);
    Drain(frames);
    std::vector<float> noise = Noise(static_cast<size_t>(rate) * 4, 600.0f, 21);
    const double noise_before = Rms(noise, noise.size() / 2);
    Run(noise, frames);
    const double noise_after = Rms(noise, noise.size() / 2);
    std::printf("deepfilter %d Hz white noise: %.1f dB\n", rate,
                Db((noise_after + 1e-6) / noise_before));
    CHECK(Db((noise_after + 1e-6) / noise_before) < -20.0);

    Drain(frames);
    std::vector<float> voice =
        Voice(static_cast<size_t>(rate) * 4, rate, 4000.0f);
    const double voice_before = Rms(voice, voice.size() / 2);
    Run(voice, frames);
    const double voice_after = Rms(voice, voice.size() / 2);
    std::printf("deepfilter %d Hz voice: %.1f dB\n", rate,
                Db(voice_after / voice_before));
    CHECK(Db(voice_after / voice_before) > -6.0);
    CHECK(Db(voice_after / voice_before) < 3.0);
  }
  TestKeyboardComparison();
  Benchmark(FNF_BACKEND_DEEPFILTER, "deepflt", 48000);
  Benchmark(FNF_BACKEND_DEEPFILTER, "deepflt", 16000);
  // Verify releasing models on NONE and re-creating works cleanly.
  CHECK(fnf_set_backend(FNF_BACKEND_NONE) == 1);
  Drain(480);
  CHECK(fnf_set_backend(FNF_BACKEND_DEEPFILTER_BALANCED) == 1);
  Drain(480);
  // Second call after crossfade finishes reclaims any previous level.
  CHECK(fnf_set_backend(FNF_BACKEND_DEEPFILTER_BALANCED) == 1);
  std::vector<float> clicks = KeyboardClicks(48000 * 2, 48000, 4500.0f, 31);
  const double before = Rms(clicks, 24000);
  Run(clicks, 480);
  const double after = Rms(clicks, 24000);
  CHECK(Db((after + 1e-6) / before) < -20.0);
  CHECK(fnf_set_backend(FNF_BACKEND_NONE) == 1);
#endif
}

}

int main() {
  TestNoneIsBitExact();
  for (int rate : {48000, 32000, 16000}) {
    TestRnnoiseReducesNoise(rate);
    TestRnnoiseKeepsVoice(rate);
  }
  TestGate();
  TestSwitchIsClickFree();
  TestRecoversFromInvalidInput();
  TestUnsupportedSizesBypass();
  TestNoAllocationWhileProcessing();
  TestConcurrentSwitching();
  for (int rate : {48000, 32000, 16000}) {
    Benchmark(FNF_BACKEND_RNNOISE, "rnnoise", rate);
  }
  Benchmark(FNF_BACKEND_GATE, "gate", 48000);
  TestDeepFilterIfEnabled();
  std::printf(g_failures == 0 ? "OK\n" : "%d failures\n", g_failures);
  return g_failures == 0 ? 0 : 1;
}
