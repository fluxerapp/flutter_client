import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioHoldProvider = NotifierProvider<AudioHold, bool>(AudioHold.new);

class AudioHold extends Notifier<bool> {
  @override
  bool build() => false;

  void hold() => state = true;

  void release() => state = false;
}
