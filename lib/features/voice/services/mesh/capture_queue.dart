typedef CaptureTask = Future<void> Function(bool Function() isWanted);

class CaptureQueue {
  Future<void> _tail = Future<void>.value();
  int _generation = 0;
  bool _closed = false;

  Future<void> run(CaptureTask task) {
    final int generation = _generation;
    bool isWanted() => !_closed && generation == _generation;
    final Future<void> result = _tail.then((_) async {
      if (!isWanted()) {
        return;
      }
      try {
        await task(isWanted);
      } on Object {
        if (isWanted()) {
          rethrow;
        }
      }
    });
    _tail = result.then((_) {}, onError: (Object _) {});
    return result;
  }

  Future<void> stop(Future<void> Function() release) {
    _generation++;
    final Future<void> released = release();
    _tail = _tail.then((_) => released).then((_) {}, onError: (Object _) {});
    return released;
  }

  void close() {
    _closed = true;
  }
}
