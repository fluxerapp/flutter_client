import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/session_authorization_header.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

const int _kOtherAccountMentionLimit = 10;

class AccountSwitchActions {
  AccountSwitchActions(WidgetRef ref) : _container = ref.container;

  final ProviderContainer _container;

  Future<List<StoredAccount>> _accounts() async {
    await _container.read(accountManagerProvider.notifier).loadAccounts();
    return _container.read(accountManagerProvider).accounts;
  }

  Future<List<StoredAccount>> _switcherAccounts() async {
    await _accounts();
    final List<StoredAccount> ordered = _container.read(
      switcherAccountsProvider,
    );
    return ordered;
  }

  String? get _currentUserId => _container.read(currentUserIdProvider);

  Future<bool> switchAdjacent({required int direction}) async {
    final List<StoredAccount> accounts = await _switcherAccounts();
    if (accounts.length < 2) {
      return false;
    }
    final int current = accounts.indexWhere(
      (StoredAccount a) => a.userId == _currentUserId,
    );
    final StoredAccount target = current < 0
        ? (direction > 0 ? accounts.first : accounts.last)
        : accounts[(current + direction + accounts.length) % accounts.length];
    return await switchTo(target);
  }

  Future<bool> switchRecent() async {
    final List<StoredAccount> accounts = await _accounts();
    for (final StoredAccount account in accounts) {
      if (account.userId != _currentUserId) {
        return await switchTo(account);
      }
    }
    return false;
  }

  Future<bool> switchSlot(int slotIndex) async {
    final List<StoredAccount> accounts = await _switcherAccounts();
    if (slotIndex < 0 || slotIndex >= accounts.length) {
      return false;
    }
    return await switchTo(accounts[slotIndex]);
  }

  Future<bool> switchTo(StoredAccount account, {String? redirectPath}) async {
    if (account.userId == _currentUserId) {
      if (redirectPath != null) {
        _container.read(fluxerRouterProvider).go(redirectPath);
      }
      return true;
    }
    if (!account.isValid) {
      await openAddAccountScreen(expiredAccount: account);
      return true;
    }
    final FluxerLocalizations l10n = _container.read(appLocalizationsProvider);
    try {
      await _container
          .read(accountManagerProvider.notifier)
          .switchToAccount(
            account.userId,
            ignoreIfPending: true,
            path: redirectPath,
          );
    } on AccountSwitchSupersededFailure {
      return true;
    } on Object catch (error) {
      talker.warning('[AccountSwitch] Account switch failed: $error');
      _container
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: l10n.accountSwitchFailed,
              variant: FluxerToastVariant.danger,
            ),
          );
    }
    return true;
  }

  Future<bool> _jumpToNextMentionedAccount(FluxerLocalizations l10n) async {
    final List<AccountEntry> entries = _container.read(accountEntriesProvider);
    final int current = entries.indexWhere(
      (AccountEntry entry) => entry.isCurrent,
    );
    for (int step = 1; step < entries.length; step++) {
      final AccountEntry entry = entries[(current + step) % entries.length];
      if (entry.mentionCount > 0) {
        return await switchTo(entry.account);
      }
    }
    _container
        .read(toastProvider.notifier)
        .show(FluxerToast(message: l10n.keybindsNoOtherAccountMentions));
    return true;
  }

  Future<bool> jumpToNewestOtherAccountMention() async {
    final FluxerLocalizations l10n = _container.read(appLocalizationsProvider);
    if (_container.read(accountTabsEnabledProvider)) {
      return await _jumpToNextMentionedAccount(l10n);
    }
    final List<StoredAccount> others = (await _accounts())
        .where((StoredAccount a) => a.userId != _currentUserId && a.isValid)
        .toList();
    final List<_OtherAccountMention> mentions =
        <_OtherAccountMention>[
          for (final List<_OtherAccountMention> batch in await Future.wait(
            others.map(_loadMentions),
          ))
            ...batch,
        ]..sort(
          (_OtherAccountMention a, _OtherAccountMention b) =>
              b.sortKey.compareTo(a.sortKey),
        );
    if (mentions.isEmpty) {
      _container
          .read(toastProvider.notifier)
          .show(FluxerToast(message: l10n.keybindsNoOtherAccountMentions));
      return true;
    }
    final _OtherAccountMention target = mentions.first;
    return await switchTo(target.account, redirectPath: target.path);
  }

  Future<List<_OtherAccountMention>> _loadMentions(
    StoredAccount account,
  ) async {
    try {
      final authRepository = _container.read(authRepositoryProvider);
      final AuthSession? session = await authRepository.getSession(
        account.userId,
      );
      if (session == null) {
        return const <_OtherAccountMention>[];
      }
      final InstanceConfigSnapshot instance = await authRepository
          .resolveInstanceSnapshotForUser(account.userId);
      final Response<Object?> response =
          await Dio(
            BaseOptions(
              baseUrl: instance.apiBaseUrl,
              headers: <String, Object?>{
                'Authorization': formatSessionAuthorizationHeader(
                  session.token,
                ),
              },
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
            ),
          ).get<Object?>(
            '/users/@me/mentions',
            queryParameters: <String, Object?>{
              'limit': '$_kOtherAccountMentionLimit',
              'roles': 'true',
              'everyone': 'true',
              'guilds': 'true',
            },
          );
      final Object? data = response.data;
      if (data is! List) {
        return const <_OtherAccountMention>[];
      }
      return <_OtherAccountMention>[
        for (final Object? raw in data)
          if (_OtherAccountMention.fromJson(account, raw)
              case final _OtherAccountMention mention)
            mention,
      ];
    } on Object catch (error) {
      talker.debug('[AccountSwitch] Mention load failed: $error');
      return const <_OtherAccountMention>[];
    }
  }
}

class _OtherAccountMention {
  const _OtherAccountMention({
    required this.account,
    required this.channelId,
    required this.messageId,
    required this.guildId,
    required this.timestamp,
  });

  final StoredAccount account;
  final String channelId;
  final String messageId;
  final String? guildId;
  final DateTime? timestamp;

  int get sortKey => timestamp?.millisecondsSinceEpoch ?? 0;

  String get path {
    final String? guild = guildId;
    if (guild == null || guild.isEmpty) {
      return RoutePaths.dmChannelMessage(channelId, messageId);
    }
    return RoutePaths.guildChannelMessage(guild, channelId, messageId);
  }

  static _OtherAccountMention? fromJson(StoredAccount account, Object? raw) {
    if (raw is! Map) {
      return null;
    }
    final Object? channelId = raw['channel_id'];
    final Object? messageId = raw['id'];
    if (channelId is! String || messageId is! String) {
      return null;
    }
    final Object? guildId = raw['guild_id'];
    final Object? timestamp = raw['timestamp'];
    return _OtherAccountMention(
      account: account,
      channelId: channelId,
      messageId: messageId,
      guildId: guildId is String ? guildId : null,
      timestamp: timestamp is String ? DateTime.tryParse(timestamp) : null,
    );
  }
}
