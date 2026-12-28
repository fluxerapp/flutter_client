import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/video.dart';

class EngineParticipant extends ChangeNotifier {
  EngineParticipant({required this.userId, required this.sessionId});

  final String userId;
  final String sessionId;

  void changed() => notifyListeners();

  EngineVideo? _camera;

  EngineVideo? get camera => _camera;

  set camera(EngineVideo? camera) {
    if (!identical(camera, _camera)) {
      _camera?.close();
      _camera = camera;
      notifyListeners();
    }
  }
}
