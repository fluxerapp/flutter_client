Future<void> mapLimited<T>(
  List<T> items,
  int limit,
  Future<void> Function(T item) run, {
  bool Function()? cancelled,
}) async {
  int next = 0;
  Future<void> worker() async {
    while (next < items.length && !(cancelled?.call() ?? false)) {
      final T item = items[next++];
      await run(item);
    }
  }

  final int workers = limit < items.length ? limit : items.length;
  await Future.wait(<Future<void>>[for (int i = 0; i < workers; i++) worker()]);
}
