import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/deep_links/log_sanitizer.dart';
import 'package:fluxer_app/core/deep_links/path_policy.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/app/splash_exit_allowed_provider.dart';
import 'package:fluxer_app/core/providers/app/startup_gateway_fallback_provider.dart';
import 'package:fluxer_app/core/providers/gateway/reconnect_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_registration_url_code_provider.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/guilds/utils/invites/link_parser.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/settings/providers/preferences/default_apps_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/open_user_settings_deep_link.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_url_launcher.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'deep_link_handler.g.dart';

final RegExp _userIdPattern = RegExp(r'^[0-9]{1,20}$');

@Riverpod(keepAlive: true)
class DeepLinkHandler extends _$DeepLinkHandler {
  static bool _initialLinkTaken = false;

  final AppLinks _appLinks = AppLinks();
  Uri? _pendingDeepLink;

  @override
  void build() {
    final StreamSubscription<Uri> subscription = _appLinks.uriLinkStream.listen(
      (Uri uri) {
        if (isActiveSession(ref)) {
          _handleDeepLink(uri);
        }
      },
      onError: (Object error) {
        talker.error('[DeepLink] Error receiving deep link: $error');
      },
    );
    ref.onDispose(subscription.cancel);
    unawaited(_checkInitialLink());
  }

  Future<void> _checkInitialLink() async {
    if (_initialLinkTaken || !isActiveSession(ref)) {
      return;
    }
    _initialLinkTaken = true;
    try {
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        _handleDeepLink(initialLink);
      }
    } on Exception catch (e) {
      talker.error('[DeepLink] Error getting initial link: $e');
    }
  }

  void _handleDeepLink(Uri uri) {
    final Uri normalizedUri = normalizeIncomingDeepLinkUri(uri);
    talker.info('[DeepLink] Received: ${sanitizeDeepLinkForLog(uri)}');

    if (_tryDeferOAuthDeepLinkToBrowser(uri)) {
      return;
    }

    if (_tryDeferOtherInstanceLinkToBrowser(uri)) {
      return;
    }

    if (_tryHandleResetLink(normalizedUri)) {
      return;
    }

    if (_tryHandleRecoverLink(normalizedUri)) {
      return;
    }

    _extractRegistrationUrlCode(normalizedUri);

    if (!isAllowedDeepLinkPath(normalizedUri)) {
      talker.info(
        '[DeepLink] Ignored non-routable path: ${normalizedUri.path}',
      );
      return;
    }

    final isAuthenticated = ref.read(authStateProvider);
    if (!isAuthenticated) {
      _pendingDeepLink = normalizedUri;
      _extractInviteCode(normalizedUri);
      talker.info('[DeepLink] Queued for after auth');
      return;
    }

    _processDeepLink(normalizedUri);
  }

  bool _tryDeferOAuthDeepLinkToBrowser(Uri uri) {
    final String instanceWebAppBase = ref.read(instanceWebAppBaseUrlProvider);
    if (!isFluxerOAuthDeepLinkUri(
      uri,
      instanceWebAppBase: instanceWebAppBase,
    )) {
      return false;
    }
    talker.info(
      '[DeepLink] Deferring OAuth URL to browser: ${sanitizeDeepLinkForLog(uri)}',
    );
    final browser = ref.read(defaultAppsPreferencesProvider);
    unawaited(openInBrowserOnly(uri, browser: browser));
    return true;
  }

  bool _tryDeferOtherInstanceLinkToBrowser(Uri uri) {
    final String instanceWebAppBase = ref.read(instanceWebAppBaseUrlProvider);
    if (!isOfficialLinkForOtherInstance(
          uri,
          instanceWebAppBase: instanceWebAppBase,
        ) &&
        !isUnofficialLinkForOtherInstance(
          uri,
          instanceWebAppBase: instanceWebAppBase,
        )) {
      return false;
    }
    talker.info(
      '[DeepLink] Opening link for another instance in browser: '
      '${sanitizeDeepLinkForLog(uri)}',
    );
    final browser = ref.read(defaultAppsPreferencesProvider);
    unawaited(openInBrowserOnly(uri, browser: browser));
    return true;
  }

  void _extractInviteCode(Uri uri) {
    final String inviteBase = ref.read(instanceInviteBaseUrlProvider);
    final String? code = parseInviteCode(
      uri.toString(),
      inviteUrlBases: <String>[inviteBase],
    );
    if (code != null) {
      ref.read(pendingInviteCodeProvider.notifier).store(code);
      talker.info('[DeepLink] Stored invite code for auth flow');
      return;
    }
    if (uri.pathSegments.length >= 2 && uri.pathSegments.first == 'invite') {
      final String codeFromPath = uri.pathSegments[1];
      ref.read(pendingInviteCodeProvider.notifier).store(codeFromPath);
      talker.info('[DeepLink] Stored invite code for auth flow');
    }
  }

  void _extractRegistrationUrlCode(Uri uri) {
    final String? code = parseRegistrationUrlCode(uri.toString());
    if (code == null) {
      return;
    }
    ref.read(pendingRegistrationUrlCodeProvider.notifier).store(code);
    talker.info('[DeepLink] Stored registration URL code');
  }

  bool _tryHandleResetLink(Uri uri) {
    if (uri.pathSegments.firstOrNull != 'reset') {
      return false;
    }

    var token = uri.queryParameters['token'];
    if (token == null && uri.fragment.isNotEmpty) {
      final fragmentParams = Uri.splitQueryString(uri.fragment);
      token = fragmentParams['token'];
    }

    if (token == null || token.isEmpty) {
      talker.warning('[DeepLink] Reset link missing token');
      return false;
    }

    talker.info('[DeepLink] Password reset token received');
    ref.read(loginViewModelProvider.notifier).setResetToken(token);

    ref.read(fluxerRouterProvider).go('/login');

    return true;
  }

  bool _tryHandleRecoverLink(Uri uri) {
    if (uri.pathSegments.firstOrNull != 'recover' ||
        !ref.read(instanceRuntimeConfigProvider).usernameSignIn) {
      return false;
    }
    if (ref.read(authStateProvider)) {
      return true;
    }
    final Map<String, String> params = uri.fragment.isEmpty
        ? const <String, String>{}
        : Uri.splitQueryString(uri.fragment);
    ref
        .read(loginViewModelProvider.notifier)
        .showRecoverAccountScreen(
          login: params['username'] ?? '',
          recoveryKey: params['key'] ?? '',
        );
    ref.read(fluxerRouterProvider).go('/login');
    return true;
  }

  void processPendingDeepLink() {
    final pending = _pendingDeepLink;
    _pendingDeepLink = null;
    if (pending != null) {
      _processDeepLink(pending);
    }
  }

  void handleUri(Uri uri) => _handleDeepLink(uri);

  void handlePath(String path) {
    if (path.isEmpty || !path.startsWith('/')) {
      return;
    }
    final Uri uri = Uri(path: path);
    talker.info('[DeepLink] Push path: $path');
    _handleDeepLink(uri);
  }

  void _processDeepLink(Uri uri) {
    final bool ready = shouldApplyPendingPushNavigation(
      isAuthenticated: ref.read(authStateProvider),
      isShellReady: ref.read(shellDataReadyProvider),
      isConnectionFailed: ref.read(gatewayConnectionFailedProvider),
      splashExitAllowed: ref.read(splashExitAllowedProvider),
    );
    if (!ready) {
      final String path = uri.hasQuery ? '${uri.path}?${uri.query}' : uri.path;
      ref.read(pendingPushNotificationPathProvider.notifier).store(path);
      return;
    }
    final router = ref.read(fluxerRouterProvider);
    final segments = uri.pathSegments;

    if (segments.isEmpty) {
      return;
    }

    switch (segments.first) {
      case 'invite' when segments.length >= 2:
        router.go(RoutePaths.inviteLink(segments[1]));
      case 'gift' when segments.length >= 2:
        if (!ref.read(instanceRuntimeConfigProvider).giftsEnabled) {
          talker.info('[DeepLink] Ignored gift link on instance without gifts');
          return;
        }
        router.go(RoutePaths.giftLink(segments[1]));
      case 'users' when segments.length >= 2:
        _handleUserProfileDeepLink(segments[1]);
      case 'settings' when segments.length >= 2 && segments[1] == 'user':
        _handleUserSettingsDeepLink(uri);
      case 'notifications' when segments.length == 1:
        router.go(RoutePaths.notificationsPath);
      case 'you' when segments.length == 1:
        router.go(RoutePaths.youPath);
      case 'channels':
        _handleChannelDeepLink(router, segments);
      default:
        talker.warning('[DeepLink] Unknown deep link path: ${uri.path}');
    }
  }

  void _handleUserProfileDeepLink(String userId) {
    if (!_userIdPattern.hasMatch(userId)) {
      talker.warning('[DeepLink] Ignored user link with invalid id');
      return;
    }
    final BuildContext? context = rootNavigatorKey.currentContext;
    if (context == null || !context.mounted) {
      talker.warning(
        '[DeepLink] Cannot open user profile: no navigator context',
      );
      return;
    }
    unawaited(FluxerUserProfileSheet.show(context, userId: userId));
  }

  void _handleUserSettingsDeepLink(Uri uri) {
    final UserSettingsDeepLinkTarget? target = parseUserSettingsDeepLink(uri);
    if (target == null) {
      return;
    }
    final BuildContext? context = rootNavigatorKey.currentContext;
    if (context == null || !context.mounted) {
      talker.warning(
        '[DeepLink] Cannot open user settings: no navigator context',
      );
      return;
    }
    talker.info(
      '[DeepLink] Opening user settings'
      '${target.section == null ? '' : ' (${target.section!.name})'}',
    );
    unawaited(openUserSettingsDeepLinkFromContext(context, target));
  }

  void _handleChannelDeepLink(GoRouter router, List<String> segments) {
    if (segments.length >= 2 && segments[1] == '@me') {
      if (segments.length >= 4) {
        unawaited(
          navigateToChannelJumpLinkVia(
            ref: ref,
            link: MessageJumpLink(
              scope: '@me',
              channelId: segments[2],
              messageId: segments[3],
            ),
          ),
        );
        return;
      }
      if (segments.length >= 3) {
        unawaited(
          navigateToChannelJumpLinkVia(
            ref: ref,
            link: ChannelJumpLink(scope: '@me', channelId: segments[2]),
          ),
        );
        return;
      }
      router.go(RoutePaths.me);
      return;
    }
    if (segments.length >= 2 &&
        (segments[1] == '@explore' || segments[1] == '@discover')) {
      router.go(RoutePaths.discover);
      return;
    }
    if (segments.length >= 2 && segments[1] == '@favorites') {
      if (segments.length >= 4) {
        router.go(RoutePaths.favoritesChannelMessage(segments[2], segments[3]));
        return;
      }
      if (segments.length >= 3) {
        router.go(RoutePaths.favoritesChannel(segments[2]));
        return;
      }
      router.go(RoutePaths.favoritesBase);
      return;
    }
    final ChannelJumpLink? link = channelJumpLinkFromPathSegments(segments);
    if (link != null) {
      unawaited(navigateToChannelJumpLinkVia(ref: ref, link: link));
      return;
    }
    if (segments.length >= 2) {
      router.go(RoutePaths.guild(segments[1]));
    }
  }
}
