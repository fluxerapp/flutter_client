import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_rail_item_semantics.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';

GuildNavbarGuild _guild(String id) => GuildNavbarGuild(
  guild: Guild(id: id, name: id),
);

void main() {
  const GuildNavbarFolder folder = GuildNavbarFolder(
    id: 7,
    guilds: <Guild>[
      Guild(id: 'f1', name: 'f1'),
      Guild(id: 'f2', name: 'f2'),
      Guild(id: 'f3', name: 'f3'),
    ],
  );
  final List<GuildNavbarItem> items = <GuildNavbarItem>[
    _guild('a'),
    folder,
    _guild('b'),
  ];

  group('guildRailMoveTargets', () {
    test('first top-level item has only a next sibling', () {
      expect(
        guildRailMoveTargets(items, itemId: 'a'),
        const GuildRailMoveTargets(
          next: GuildRailSibling(id: '7', isFolder: true),
          folderCount: 1,
        ),
      );
    });

    test('folder in the middle sees guild neighbours on both sides', () {
      expect(
        guildRailMoveTargets(items, itemId: '7'),
        const GuildRailMoveTargets(
          previous: GuildRailSibling(id: 'a', isFolder: false),
          next: GuildRailSibling(id: 'b', isFolder: false),
          folderCount: 1,
        ),
      );
    });

    test('last top-level item has only a previous sibling', () {
      expect(
        guildRailMoveTargets(items, itemId: 'b'),
        const GuildRailMoveTargets(
          previous: GuildRailSibling(id: '7', isFolder: true),
          folderCount: 1,
        ),
      );
    });

    test('guild inside a folder moves among the folder guilds', () {
      expect(
        guildRailMoveTargets(items, itemId: 'f2', parentFolderId: '7'),
        const GuildRailMoveTargets(
          previous: GuildRailSibling(id: 'f1', isFolder: false),
          next: GuildRailSibling(id: 'f3', isFolder: false),
          folderCount: 1,
        ),
      );
      expect(
        guildRailMoveTargets(items, itemId: 'f1', parentFolderId: '7'),
        const GuildRailMoveTargets(
          next: GuildRailSibling(id: 'f2', isFolder: false),
          folderCount: 1,
        ),
      );
    });

    test('unknown item or folder yields no move targets', () {
      expect(
        guildRailMoveTargets(items, itemId: 'missing'),
        const GuildRailMoveTargets(folderCount: 1),
      );
      expect(
        guildRailMoveTargets(items, itemId: 'f1', parentFolderId: '99'),
        const GuildRailMoveTargets(folderCount: 1),
      );
    });

    test('counts no folders when the rail has none', () {
      expect(
        guildRailMoveTargets(<GuildNavbarItem>[
          _guild('x'),
          _guild('y'),
        ], itemId: 'x'),
        const GuildRailMoveTargets(
          next: GuildRailSibling(id: 'y', isFolder: false),
        ),
      );
    });
  });
}
