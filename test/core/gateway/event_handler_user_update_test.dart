import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';

void main() {
  late FluxerDatabase database;

  setUp(() => database = openTestDatabase());

  tearDown(() => database.close());

  test('USER_UPDATE reports the new profile of that user', () async {
    final List<UserPrivateResponse> updates = <UserPrivateResponse>[];
    final GatewayEventHandler reporting = GatewayEventHandler(
      database: database,
      onCurrentUserUpdate: updates.add,
    );

    await reporting.handle(
      UserUpdateEvent(user: UserPrivateResponse.fromJson(_privateUser())),
    );
    await pumpEventQueue();

    expect(updates.single.id, '100');
    expect(updates.single.username, 'tester');
    expect(updates.single.avatar, 'new-hash');
  });
}

Map<String, dynamic> _privateUser() => <String, dynamic>{
  'id': '100',
  'username': 'tester',
  'discriminator': '0002',
  'global_name': null,
  'avatar': 'new-hash',
  'avatar_color': null,
  'flags': 0,
  'is_staff': false,
  'acls': <String>[],
  'traits': <String>[],
  'email': null,
  'phone': null,
  'bio': null,
  'pronouns': null,
  'accent_color': null,
  'banner': null,
  'banner_color': null,
  'mfa_enabled': false,
  'verified': true,
  'has_verified_phone': false,
  'premium_type': null,
  'premium_since': null,
  'premium_until': null,
  'premium_will_cancel': false,
  'premium_billing_cycle': null,
  'premium_lifetime_sequence': null,
  'premium_badge_hidden': false,
  'premium_badge_masked': false,
  'premium_badge_timestamp_hidden': false,
  'premium_badge_sequence_hidden': false,
  'premium_purchase_disabled': false,
  'premium_enabled_override': false,
  'premium_discriminator': false,
  'premium_perks_disabled': false,
  'password_last_changed_at': null,
  'required_actions': <String>[],
  'nsfw_allowed': true,
  'has_dismissed_premium_onboarding': false,
  'has_ever_purchased': false,
  'has_unread_gift_inventory': false,
  'unread_gift_inventory_count': 0,
  'used_mobile_client': true,
  'pending_bulk_message_deletion': null,
};
