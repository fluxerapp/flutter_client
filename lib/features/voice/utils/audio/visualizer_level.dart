import 'package:livekit_client/livekit_client.dart';

double audioVisualizerPeak(AudioVisualizerEvent event) {
  double peak = 0;
  for (final Object? entry in event.event) {
    if (entry is num && entry > peak) {
      peak = entry.toDouble();
    }
  }
  return peak.clamp(0, 1);
}
