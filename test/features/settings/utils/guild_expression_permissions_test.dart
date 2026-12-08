import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/settings/domain/guild/expressions/guild_emoji_settings_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/expressions/guild_expression_uploader.dart';
import 'package:fluxer_app/features/settings/domain/guild/expressions/guild_sticker_settings_entry.dart';
import 'package:fluxer_app/features/settings/utils/guild/guild_expression_permissions.dart';
import 'package:fluxer_dart/constants.dart';

void main() {
  const GuildExpressionUploader ownerUploader = GuildExpressionUploader(
    id: 'user-1',
    username: 'owner',
  );
  const GuildEmojiSettingsEntry emoji = GuildEmojiSettingsEntry(
    id: '1',
    name: 'wave',
    animated: false,
    uploader: ownerUploader,
  );
  const GuildStickerSettingsEntry sticker = GuildStickerSettingsEntry(
    id: '1',
    name: 'wave',
    description: 'waves',
    tags: <String>['wave'],
    uploader: ownerUploader,
  );

  test('manage expressions can modify any emoji or sticker', () {
    const int permissions = PermissionBits.manageExpressions;
    expect(
      canModifyGuildEmoji(
        emoji: emoji,
        permissions: permissions,
        currentUserId: 'user-2',
      ),
      isTrue,
    );
    expect(
      canModifyGuildSticker(
        sticker: sticker,
        permissions: permissions,
        currentUserId: 'user-2',
      ),
      isTrue,
    );
  });

  test('create expressions can modify own expressions only', () {
    const int permissions = PermissionBits.createExpressions;
    expect(
      canModifyGuildEmoji(
        emoji: emoji,
        permissions: permissions,
        currentUserId: 'user-1',
      ),
      isTrue,
    );
    expect(
      canModifyGuildEmoji(
        emoji: emoji,
        permissions: permissions,
        currentUserId: 'user-2',
      ),
      isFalse,
    );
    expect(
      canModifyGuildSticker(
        sticker: sticker,
        permissions: permissions,
        currentUserId: 'user-1',
      ),
      isTrue,
    );
    expect(
      canModifyGuildSticker(
        sticker: sticker,
        permissions: permissions,
        currentUserId: null,
      ),
      isFalse,
    );
  });

  test('clone settings require manage guild permission', () {
    expect(canManageGuildCloneSettings(PermissionBits.manageGuild), isTrue);
    expect(
      canManageGuildCloneSettings(PermissionBits.createExpressions),
      isFalse,
    );
  });

  test('purge requires expression purge guild feature', () {
    expect(
      canPurgeGuildExpressions(const <String>[
        GuildFeatures.expressionPurgeAllowed,
      ]),
      isTrue,
    );
    expect(canPurgeGuildExpressions(const <String>[]), isFalse);
  });
}
