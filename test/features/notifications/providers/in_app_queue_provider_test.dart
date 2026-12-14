import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:fluxer_app/features/notifications/providers/in_app_queue_provider.dart';

InAppMessage _n(String id, {String channelId = 'c1'}) => InAppMessage(
  messageId: id,
  channelId: channelId,
  title: 'Author',
  body: 'Body $id',
  path: '/channels/@me/$channelId',
);

void main() {
  late ProviderContainer container;
  late InAppQueue queue;

  List<String> ids() => container
      .read(inAppQueueProvider)
      .map((InAppMessage n) => n.messageId)
      .toList();

  setUp(() {
    container = ProviderContainer();
    queue = container.read(inAppQueueProvider.notifier);
  });

  tearDown(() => container.dispose());

  test('enqueues in order and ignores duplicates', () {
    queue
      ..enqueue(_n('1'))
      ..enqueue(_n('2'))
      ..enqueue(_n('1'));
    expect(ids(), <String>['1', '2']);
  });

  test('caps the queue while keeping the active card', () {
    for (int i = 0; i < InAppQueue.kLimit + 3; i++) {
      queue.enqueue(_n('$i'));
    }
    final List<String> result = ids();
    expect(result, hasLength(InAppQueue.kLimit));
    expect(result.first, '0');
    expect(result.last, '${InAppQueue.kLimit + 2}');
  });

  test('advance removes the active card', () {
    queue
      ..enqueue(_n('1'))
      ..enqueue(_n('2'))
      ..advance();
    expect(ids(), <String>['2']);
  });

  test('removes by channel and by message', () {
    queue
      ..enqueue(_n('1'))
      ..enqueue(_n('2', channelId: 'c2'))
      ..enqueue(_n('3'))
      ..enqueue(_n('4', channelId: 'c2'))
      ..removeChannel('c1');
    expect(ids(), <String>['2', '4']);
    queue.removeMessages('c2', <String>['4']);
    expect(ids(), <String>['2']);
    queue.removeMessages('c1', <String>['2']);
    expect(ids(), <String>['2']);
  });

  test('clear empties the queue', () {
    queue
      ..enqueue(_n('1'))
      ..clear();
    expect(ids(), isEmpty);
  });
}
