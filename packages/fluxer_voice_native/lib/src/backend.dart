abstract interface class EngineBackend {
  Stream<Map<String, Object?>> get events;

  int get address;

  bool send(Map<String, Object?> command);

  void dispose();
}
