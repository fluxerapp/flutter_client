import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/member_presence_subscriptions.dart';

MemberPresenceSubscriptions _subscriptions(List<String> sent) =>
    MemberPresenceSubscriptions(
      send: (String guildId, List<String> userIds) =>
          sent.add('$guildId:${userIds.join(',')}'),
    );

void main() {
  test('debounces subscribes into one sorted request per guild', () {
    fakeAsync((FakeAsync async) {
      final List<String> sent = <String>[];
      _subscriptions(sent)
        ..subscribe('g1', 'u2')
        ..subscribe('g1', 'u1')
        ..subscribe('g2', 'u3');
      expect(sent, isEmpty);
      async.elapse(kMemberPresenceSubscriptionSyncDebounce);
      expect(sent, <String>['g1:u1,u2', 'g2:u3']);
    });
  });

  test('unsubscribing the last holder sends the remaining members now', () {
    fakeAsync((FakeAsync async) {
      final List<String> sent = <String>[];
      final MemberPresenceSubscriptions subscriptions = _subscriptions(sent)
        ..subscribe('g1', 'u1')
        ..subscribe('g1', 'u2');
      async.elapse(kMemberPresenceSubscriptionSyncDebounce);
      sent.clear();

      subscriptions.unsubscribe('g1', 'u1');
      expect(sent, <String>['g1:u2']);

      subscriptions.unsubscribe('g1', 'u2');
      expect(sent.last, 'g1:');
      expect(subscriptions.subscribedUserIds('g1'), isEmpty);
    });
  });

  test('keeps a member subscribed while another profile still holds it', () {
    fakeAsync((FakeAsync async) {
      final List<String> sent = <String>[];
      final MemberPresenceSubscriptions subscriptions = _subscriptions(sent)
        ..subscribe('g1', 'u1')
        ..subscribe('g1', 'u1');
      async.elapse(kMemberPresenceSubscriptionSyncDebounce);
      expect(sent, hasLength(1));

      subscriptions.unsubscribe('g1', 'u1');
      expect(sent, hasLength(1));
      expect(subscriptions.subscribedUserIds('g1'), <String>['u1']);

      subscriptions.unsubscribe('g1', 'u1');
      expect(sent.last, 'g1:');
    });
  });

  test('evicts the least recently opened member past the cap', () {
    fakeAsync((FakeAsync async) {
      final MemberPresenceSubscriptions subscriptions = _subscriptions(
        <String>[],
      );
      for (var i = 0; i <= kMemberPresenceSubscriptionMaxSize; i++) {
        subscriptions.subscribe('g1', 'u$i');
      }
      final List<String> userIds = subscriptions.subscribedUserIds('g1');
      expect(userIds, hasLength(kMemberPresenceSubscriptionMaxSize));
      expect(userIds, isNot(contains('u0')));
      expect(userIds, contains('u$kMemberPresenceSubscriptionMaxSize'));
    });
  });

  test('resends every guild after a reconnect', () {
    fakeAsync((FakeAsync async) {
      final List<String> sent = <String>[];
      _subscriptions(sent)
        ..subscribe('g1', 'u1')
        ..subscribe('g2', 'u2')
        ..resendAll();
      expect(sent, <String>['g1:u1', 'g2:u2']);
      async.elapse(kMemberPresenceSubscriptionSyncDebounce);
      expect(sent, hasLength(2));
    });
  });

  test('ignores calls after dispose', () {
    fakeAsync((FakeAsync async) {
      final List<String> sent = <String>[];
      _subscriptions(sent)
        ..subscribe('g1', 'u1')
        ..dispose()
        ..subscribe('g1', 'u2')
        ..resendAll();
      async.elapse(kMemberPresenceSubscriptionSyncDebounce);
      expect(sent, isEmpty);
    });
  });
}
