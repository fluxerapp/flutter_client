import 'package:fluxer_voice_native/src/sound.dart';

abstract interface class EngineBackend {
  Stream<Map<String, Object?>> get events;

  int get address;

  bool send(Map<String, Object?> command);

  bool playSound(int sound, SoundClip clip, double gain);

  void dispose();
}
