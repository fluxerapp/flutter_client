import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/synced_preferences/generated/fluxer/user/preferences/v1/pickers.pb.dart'
    as pickers_pb;
import 'package:fluxer_app/core/synced_preferences/usage_frecency.dart';

const int _day = 24 * 60 * 60 * 1000;
const int _now = 1_800_000_000_000;

UsageEntry _entry(int count, List<int> uses) =>
    UsageEntry(count: count, recentUsesMs: uses);

UsageIdentity? _byId(String key) => isValidUsageKey(key)
    ? (key: key, identity: key.substring(key.lastIndexOf(':') + 1))
    : null;

void main() {
  group('usageScore', () {
    test('weights each recent use by how many days old it is', () {
      expect(usageScore(_entry(1, [_now]), _now), 100);
      expect(usageScore(_entry(1, [_now - 3 * _day]), _now), 100);
      expect(usageScore(_entry(1, [_now - 4 * _day]), _now), 70);
      expect(usageScore(_entry(1, [_now - 15 * _day]), _now), 70);
      expect(usageScore(_entry(1, [_now - 30 * _day]), _now), 50);
      expect(usageScore(_entry(1, [_now - 45 * _day]), _now), 30);
      expect(usageScore(_entry(1, [_now - 80 * _day]), _now), 10);
      expect(usageScore(_entry(1, [_now - 81 * _day]), _now), 1);
      expect(
        usageScore(_entry(3, [_now - 20 * _day, _now - _day, _now]), _now),
        250,
      );
    });
  });

  group('recordUses', () {
    test('counts every use, keeps the 10 newest times and logs pending', () {
      var usage = <String, UsageEntry>{};
      var pending = <PendingUse>[];
      for (var i = 0; i < 12; i++) {
        final RecordedUses recorded = recordUses(
          usage,
          pending,
          ['a'],
          _now + i,
          normalizePlainUsageKey,
        );
        usage = recorded.usage;
        pending = recorded.pending;
      }
      expect(usage['a']!.count, 12);
      expect(usage['a']!.recentUsesMs, [for (var i = 2; i < 12; i++) _now + i]);
      expect(pending.length, 12);
    });

    test('records repeated keys in one call as separate uses', () {
      final RecordedUses recorded = recordUses(
        const {},
        const [],
        ['a', 'a', 'b'],
        _now,
        normalizePlainUsageKey,
      );
      expect(recorded.usage, {
        'a': _entry(2, [_now, _now]),
        'b': _entry(1, [_now]),
      });
      expect(recorded.pending, const [
        PendingUse('a', _now),
        PendingUse('a', _now),
        PendingUse('b', _now),
      ]);
    });

    test(
      'reuses the stored key for the same identity and reports invalid keys',
      () {
        final RecordedUses recorded = recordUses(
          {
            'g1:5': _entry(1, [_now - _day]),
          },
          const [],
          ['g2:5', ''],
          _now,
          _byId,
        );
        expect(recorded.usage, {
          'g1:5': _entry(2, [_now - _day, _now]),
        });
        expect(recorded.invalidKeys, ['']);
      },
    );
  });

  group('rankUsageMap', () {
    test('general rank is count times score over recent use count', () {
      final UsageRanking ranking = rankUsageMap(
        {
          'heavy_old': _entry(200, [_now - 60 * _day]),
          'light_new': _entry(2, [_now, _now]),
          'stale': _entry(1, [_now - 100 * _day]),
        },
        _now,
        UsageRankFormula.general,
        normalizePlainUsageKey,
      );
      expect(ranking.rankedKeys, ['heavy_old', 'light_new', 'stale']);
      expect(ranking.rankByIdentity, {
        'heavy_old': 2000,
        'light_new': 200,
        'stale': 1,
      });
      expect(ranking.scoreByIdentity['light_new'], 200);
    });

    test('reaction rank weighs recent score above lifetime count', () {
      final UsageRanking ranking = rankUsageMap(
        {
          'heavy_old': _entry(200, [_now - 60 * _day]),
          'light_new': _entry(2, [_now, _now]),
        },
        _now,
        UsageRankFormula.reaction,
        normalizePlainUsageKey,
      );
      expect(ranking.rankedKeys, ['heavy_old', 'light_new']);
      expect(ranking.rankByIdentity, {'heavy_old': 208, 'light_new': 162});
    });

    test('skips entries without uses', () {
      expect(
        rankUsageMap(
          {'empty': _entry(3, const [])},
          _now,
          UsageRankFormula.general,
          normalizePlainUsageKey,
        ).rankedKeys,
        isEmpty,
      );
    });
  });

  group('wire codec', () {
    test('reads recent uses and falls back to last_used_ms', () {
      final usage = readUsageMap(
        {
          'new': pickers_pb.UsageStat(
            count: 4,
            lastUsedMs: Int64(_now),
            recentUsesMs: [Int64(_now - _day), Int64(_now)],
          ),
          'old': pickers_pb.UsageStat(count: 3, lastUsedMs: Int64(_now - _day)),
          'future': pickers_pb.UsageStat(
            count: 1,
            recentUsesMs: [Int64(_now + _day)],
          ),
          'zero': pickers_pb.UsageStat(lastUsedMs: Int64(_now)),
          'never': pickers_pb.UsageStat(count: 2),
        },
        _now,
        normalizePlainUsageKey,
      );
      expect(usage, {
        'new': _entry(4, [_now - _day, _now]),
        'old': _entry(3, [_now - _day, _now - _day, _now - _day]),
        'future': _entry(1, [_now]),
      });
    });

    test('merges keys that share an identity, keeping the longer key', () {
      expect(
        readUsageMap(
          {
            '5': pickers_pb.UsageStat(count: 1, recentUsesMs: [Int64(_now)]),
            'g1:5': pickers_pb.UsageStat(
              count: 2,
              recentUsesMs: [Int64(_now - _day)],
            ),
          },
          _now,
          _byId,
        ),
        {
          'g1:5': _entry(3, [_now - _day, _now]),
        },
      );
    });

    test('writes count, last use, rounded score and recent uses', () {
      final wire = <String, pickers_pb.UsageStat>{};
      writeUsageMapToWire(wire, {
        'a': _entry(5, [_now - 20 * _day, _now]),
      });
      expect(wire['a']!.count, 5);
      expect(wire['a']!.lastUsedMs, Int64(_now));
      expect(wire['a']!.score, 150);
      expect(wire['a']!.recentUsesMs, [Int64(_now - 20 * _day), Int64(_now)]);
    });

    test('keeps the 100 most recently used keys', () {
      final wire = <String, pickers_pb.UsageStat>{};
      writeUsageMapToWire(wire, {
        for (var i = 0; i < 120; i++) 'k$i': _entry(1, [_now + i]),
      });
      expect(wire.length, kMaxSavedUsageKeys);
      expect(wire.containsKey('k119'), isTrue);
      expect(wire.containsKey('k20'), isTrue);
      expect(wire.containsKey('k19'), isFalse);
    });
  });

  group('pending uses', () {
    test('replays only uses the incoming usage does not cover', () {
      const pending = [
        PendingUse('a', _now - 2),
        PendingUse('a', _now - 1),
        PendingUse('b', _now),
      ];
      final Map<String, UsageEntry> incoming = {
        'a': _entry(9, [_now - 2, _now - 1]),
      };
      expect(replayPendingUses(incoming, pending, normalizePlainUsageKey), {
        'a': _entry(9, [_now - 2, _now - 1]),
        'b': _entry(1, [_now]),
      });
      expect(prunePushedUses(pending, incoming, normalizePlainUsageKey), const [
        PendingUse('b', _now),
      ]);
    });

    test('replays uses another device has not seen on top of its counts', () {
      expect(
        replayPendingUses(
          {
            'a': _entry(7, [_now - _day]),
          },
          const [PendingUse('a', _now)],
          normalizePlainUsageKey,
        ),
        {
          'a': _entry(8, [_now - _day, _now]),
        },
      );
    });

    test('treats uses recorded alongside a saved one as saved', () {
      expect(
        prunePushedUses(
          const [PendingUse('a', _now), PendingUse('b', _now)],
          {
            'a': _entry(1, [_now]),
          },
          normalizePlainUsageKey,
        ),
        isEmpty,
      );
    });
  });

  group('mergeSavedUsage', () {
    test('takes the larger count and unions use times', () {
      final Map<String, UsageEntry> merged = mergeSavedUsage(
        {
          'a': _entry(5, [_now - 2, _now - 1]),
          'local_only': _entry(1, [_now]),
        },
        {
          'a': _entry(3, [_now - 1, _now]),
          'remote_only': _entry(2, [_now - _day]),
        },
        normalizePlainUsageKey,
      );
      expect(merged, {
        'a': _entry(5, [_now - 2, _now - 1, _now]),
        'remote_only': _entry(2, [_now - _day]),
        'local_only': _entry(1, [_now]),
      });
    });

    test('keeps the incoming entry when local is already covered', () {
      final Map<String, UsageEntry> remote = {
        'a': _entry(5, [_now - 1, _now]),
      };
      final Map<String, UsageEntry> merged = mergeSavedUsage(
        {
          'a': _entry(4, [_now]),
        },
        remote,
        normalizePlainUsageKey,
      );
      expect(merged, remote);
    });
  });

  group('dedupeBoundedIds', () {
    test('drops empty, overlong and repeated ids and caps the length', () {
      expect(dedupeBoundedIds(['a', '', 'b', 'a', 'x' * 257, 'c', 'd'], 3), [
        'a',
        'b',
        'c',
      ]);
    });
  });

  group('usage JSON codec', () {
    test('round trips a usage map', () {
      final usage = {
        'unicode:heart': _entry(3, [1000, 2000]),
        'custom:1:2': _entry(1, [5]),
      };
      expect(decodeUsageMapJson(encodeUsageMapJson(usage)), usage);
    });

    test('reads entries stored before recent uses were kept', () {
      expect(decodeUsageMapJson('{"a": [3, 5], "b": [40, 5, 2.5]}'), {
        'a': _entry(3, [5, 5, 5]),
        'b': _entry(40, List<int>.filled(10, 5)),
      });
    });

    test('decodes malformed input as empty', () {
      expect(decodeUsageMapJson(''), isEmpty);
      expect(decodeUsageMapJson('[1]'), isEmpty);
      expect(decodeUsageMapJson('{"a": "b"}'), isEmpty);
    });

    test('round trips pending uses by kind and drops malformed ones', () {
      expect(
        decodePendingUsesByKindJson(
          encodePendingUsesByKindJson({
            'emoji': const [PendingUse('a', 5)],
            'meme': const [],
          }),
        ),
        {
          'emoji': const [PendingUse('a', 5)],
        },
      );
      expect(
        decodePendingUsesByKindJson(
          '{"emoji": [["a", 5], ["", 5], ["b", 0], "x"], "meme": 3}',
        ),
        {
          'emoji': const [PendingUse('a', 5)],
          'meme': const <PendingUse>[],
        },
      );
    });
  });
}
