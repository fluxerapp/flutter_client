import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kDirectRelayOnlyKey = 'voice_direct_relay_only';

@immutable
class DirectConsentState {
  const DirectConsentState({
    required this.sequence,
    this.channelId,
    this.relayOnly = false,
  });

  final String? channelId;
  final bool relayOnly;
  final int sequence;

  bool isAgreed(String? channelId) =>
      channelId != null && this.channelId == channelId;

  @override
  bool operator ==(Object other) =>
      other is DirectConsentState &&
      other.channelId == channelId &&
      other.relayOnly == relayOnly &&
      other.sequence == sequence;

  @override
  int get hashCode => Object.hash(channelId, relayOnly, sequence);
}

final directConsentProvider =
    NotifierProvider<DirectConsent, DirectConsentState>(DirectConsent.new);

class DirectConsent extends Notifier<DirectConsentState> {
  late final Future<void> ready = _loadRelayOnly();
  bool _relayOnlyChosen = false;

  @override
  DirectConsentState build() =>
      DirectConsentState(sequence: DateTime.now().millisecondsSinceEpoch);

  void setAgreed(String channelId, {required bool agreed}) {
    if (agreed) {
      _update(channelId: channelId, relayOnly: state.relayOnly);
    } else if (state.isAgreed(channelId)) {
      _update(channelId: null, relayOnly: state.relayOnly);
    }
  }

  void joinChannel(String channelId, {required bool agreed}) =>
      _update(channelId: agreed ? channelId : null, relayOnly: state.relayOnly);

  Future<void> setRelayOnly({required bool relayOnly}) async {
    _relayOnlyChosen = true;
    _update(channelId: state.channelId, relayOnly: relayOnly);
    try {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      await preferences.setBool(kDirectRelayOnlyKey, relayOnly);
    } on Object catch (error, stackTrace) {
      talker.error('[Voice] Could not save relay-only', error, stackTrace);
    }
  }

  Future<void> _loadRelayOnly() async {
    try {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      final bool relayOnly = preferences.getBool(kDirectRelayOnlyKey) ?? false;
      if (ref.mounted && relayOnly && !_relayOnlyChosen) {
        _update(channelId: state.channelId, relayOnly: true);
      }
    } on Object catch (error, stackTrace) {
      talker.error('[Voice] Could not load relay-only', error, stackTrace);
    }
  }

  void _update({required String? channelId, required bool relayOnly}) {
    state = DirectConsentState(
      channelId: channelId,
      relayOnly: relayOnly,
      sequence: state.sequence + 1,
    );
  }
}
