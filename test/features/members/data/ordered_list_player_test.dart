import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/data/ordered_list_player.dart';
import 'package:fluxer_dart/gateway.dart';

import '../ordered_frames.dart';

void main() {
  late List<({GuildMemberListUpdateEvent event, bool animate, bool anchor})>
  published;
  late List<String> resends;
  late bool foreground;

  MemberListOrderedPlayer buildPlayer() {
    published =
        <({GuildMemberListUpdateEvent event, bool animate, bool anchor})>[];
    resends = <String>[];
    foreground = true;
    return MemberListOrderedPlayer(
      publish:
          (
            GuildMemberListUpdateEvent event, {
            required bool animate,
            required bool anchor,
          }) => published.add((event: event, animate: animate, anchor: anchor)),
      resend: (String guildId, String channelId) {
        resends.add('$guildId:$channelId');
        return true;
      },
      isForeground: () => foreground,
      currentUserId: () => 'me',
    );
  }

  List<String?> publishedRows(int index) {
    final MemberListOp op = published[index].event.ops.single;
    return <String?>[
      for (final MemberListItem item in op.items!)
        if (item.group case final MemberListGroup group)
          'g:${group.id}'
        else
          item.member?.member.user.id,
    ];
  }

  test('publishes a full frame at once without motion', () {
    buildPlayer().handle(fullFrame());

    expect(published, hasLength(1));
    expect(published.single.animate, isFalse);
    expect(published.single.anchor, isFalse);
    expect(publishedRows(0), <String?>[
      'g:online',
      'a',
      'b',
      'c',
      'g:offline',
      'd',
      'e',
    ]);
  });

  test('plays diff steps one at a time while a view is attached', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer();
      final MemberListOrderedView view = player.attachView(
        guildId: 'g1',
        channelId: 'c1',
      );
      player.handle(fullFrame());
      async.elapse(const Duration(milliseconds: 1000));
      player.handle(goOfflineFrame());

      expect(published, hasLength(2));
      expect(published[1].animate, isTrue);
      expect(publishedRows(1), <String?>[
        'g:online',
        'a',
        'b',
        'g:offline',
        'd',
        'e',
      ]);

      async.elapse(const Duration(milliseconds: 300));
      expect(published, hasLength(3));
      expect(published[2].animate, isTrue);
      expect(publishedRows(2), <String?>[
        'g:online',
        'a',
        'b',
        'g:offline',
        'c',
        'd',
        'e',
      ]);
      view.detach();
    });
  });

  test('applies diffs at once without an attached view', () {
    buildPlayer()
      ..handle(fullFrame())
      ..handle(goOfflineFrame());

    expect(published, hasLength(2));
    expect(published[1].animate, isFalse);
    expect(published[1].anchor, isTrue);
    expect(publishedRows(1), hasLength(7));
  });

  test('applies diffs at once right after a scroll', () {
    final MemberListOrderedPlayer player = buildPlayer();
    final MemberListOrderedView view = player.attachView(
      guildId: 'g1',
      channelId: 'c1',
    );
    player.handle(fullFrame());
    view.noteScroll();

    player.handle(goOfflineFrame());

    expect(published, hasLength(2));
    expect(published[1].animate, isFalse);
    view.detach();
  });

  test('a new frame replaces the running playback with one publish', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer();
      final MemberListOrderedView view = player.attachView(
        guildId: 'g1',
        channelId: 'c1',
      );
      player
        ..handle(fullFrame())
        ..handle(goOfflineFrame());
      expect(published, hasLength(2));

      player.handle(fullFrame());

      expect(published, hasLength(3));
      expect(publishedRows(2)[3], 'c');
      async.elapse(const Duration(seconds: 1));
      expect(published, hasLength(3));
      view.detach();
    });
  });

  test('a rejected frame lands the interrupted playback first', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer();
      final MemberListOrderedView view = player.attachView(
        guildId: 'g1',
        channelId: 'c1',
      );
      player
        ..handle(fullFrame())
        ..handle(goOfflineFrame())
        ..handle(goOfflineFrame(base: 9));

      expect(published, hasLength(3));
      expect(published[2].animate, isFalse);
      expect(publishedRows(2)[4], 'c');
      async.elapse(Duration.zero);
      expect(resends, <String>['g1:c1']);
      player.clearAll();
      view.detach();
    });
  });

  test('resyncs with backoff after a rejected frame', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer()
        ..handle(goOfflineFrame());

      expect(published, isEmpty);
      async.elapse(Duration.zero);
      expect(resends, <String>['g1:c1']);
      async.elapse(const Duration(milliseconds: 999));
      expect(resends, hasLength(1));
      async.elapse(const Duration(milliseconds: 1));
      expect(resends, hasLength(2));

      player.handle(fullFrame());
      async.elapse(const Duration(seconds: 30));
      expect(resends, hasLength(2));
      expect(published, hasLength(1));
    });
  });

  test('settle drops the window so the next diff resyncs', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer()
        ..handle(fullFrame())
        ..settle(guildId: 'g1', channelId: 'c1')
        ..handle(goOfflineFrame());

      async.elapse(Duration.zero);
      expect(resends, <String>['g1:c1']);
      expect(published, hasLength(1));
      player.clearAll();
    });
  });

  test('forget drops the window and running playback silently', () {
    fakeAsync((FakeAsync async) {
      final MemberListOrderedPlayer player = buildPlayer();
      final MemberListOrderedView view = player.attachView(
        guildId: 'g1',
        channelId: 'c1',
      );
      player
        ..handle(fullFrame())
        ..handle(goOfflineFrame())
        ..forget(guildId: 'g1', channelId: 'c1');

      async.elapse(const Duration(seconds: 1));
      expect(published, hasLength(2));

      player.handle(goOfflineFrame());
      async.elapse(Duration.zero);
      expect(resends, <String>['g1:c1']);
      player.clearAll();
      view.detach();
    });
  });
}
