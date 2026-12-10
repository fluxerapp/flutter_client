import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_dart/export.dart';

ResolvedMatureGateContext _gate({
  bool mature = false,
  bool guildMature = false,
}) {
  return ResolvedMatureGateContext(
    channelId: 'channel-1',
    categoryId: null,
    guildId: 'guild-1',
    effectiveMatureContent: mature,
    effectiveWarningLevel: contentWarningLevelInherit,
    effectiveWarningText: null,
    scope: MatureContentAgreementScope.channel,
    scopeId: 'channel-1',
    guildMatureContent: guildMature,
  );
}

class _User extends CurrentUserPrivateRead {
  _User({required this.unlocked});

  final bool unlocked;

  @override
  UserPrivateResponse? build(String accountUserId) =>
      UserPrivateResponse.fromJson(<String, Object?>{
        'id': accountUserId,
        'username': 'tester',
        'discriminator': '0001',
        'flags': 0,
        'is_staff': false,
        'acls': <String>[],
        'traits': <String>[],
        'mfa_enabled': false,
        'verified': true,
        'has_verified_phone': false,
        'premium_will_cancel': false,
        'premium_badge_hidden': false,
        'premium_badge_masked': false,
        'premium_badge_timestamp_hidden': false,
        'premium_badge_sequence_hidden': false,
        'premium_purchase_disabled': false,
        'premium_enabled_override': false,
        'premium_discriminator': false,
        'premium_perks_disabled': false,
        'required_actions': <String>[],
        'nsfw_allowed': true,
        'has_dismissed_premium_onboarding': false,
        'has_ever_purchased': false,
        'has_unread_gift_inventory': false,
        'unread_gift_inventory_count': 0,
        'used_mobile_client': true,
        'mature_content_unlocked': unlocked,
      });
}

Future<MatureRegionBlur> _resolve({
  required ResolvedMatureGateContext? gate,
  Future<bool>? region,
  bool unlocked = false,
}) async {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      currentUserIdProvider.overrideWithValue('user-1'),
      currentUserPrivateReadProvider(
        'user-1',
      ).overrideWith(() => _User(unlocked: unlocked)),
      inMatureBlurRegionProvider.overrideWith(
        (ref) => region ?? Future<bool>.value(true),
      ),
      matureGateContextProvider('channel-1').overrideWith((ref) => gate),
    ],
  );
  addTearDown(container.dispose);
  container.listen(matureRegionBlurProvider('channel-1'), (_, _) {});
  await pumpEventQueue();
  return await container.read(matureRegionBlurProvider('channel-1'));
}

void main() {
  test('blurs 18+ channels for a viewer who has not unlocked', () async {
    expect(await _resolve(gate: _gate(mature: true)), MatureRegionBlur.blur);
    expect(
      await _resolve(gate: _gate(guildMature: true)),
      MatureRegionBlur.blur,
    );
  });

  test('leaves other channels and direct messages alone', () async {
    expect(await _resolve(gate: _gate()), MatureRegionBlur.none);
    expect(await _resolve(gate: null), MatureRegionBlur.none);
  });

  test('leaves unlocked viewers and other countries alone', () async {
    expect(
      await _resolve(gate: _gate(mature: true), unlocked: true),
      MatureRegionBlur.none,
    );
    expect(
      await _resolve(
        gate: _gate(mature: true),
        region: Future<bool>.value(false),
      ),
      MatureRegionBlur.none,
    );
  });

  test('waits for the region only in 18+ channels', () async {
    final Future<bool> pending = Completer<bool>().future;
    expect(
      await _resolve(gate: _gate(mature: true), region: pending),
      MatureRegionBlur.pending,
    );
    expect(
      await _resolve(gate: _gate(), region: pending),
      MatureRegionBlur.none,
    );
  });
}
