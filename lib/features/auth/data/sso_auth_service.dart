import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_browser_dialog.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sign_in_webview_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class SsoAuthCancelledException implements Exception {
  const SsoAuthCancelledException();
}

class SsoAuthService {
  SsoAuthService({
    required this._webViewAvailable,
    Stream<Uri>? links,
    Future<bool> Function(Uri url)? launchBrowser,
  }) : _links = links ?? AppLinks().uriLinkStream,
       _launchBrowser =
           launchBrowser ??
           ((Uri url) => launchUrl(url, mode: LaunchMode.externalApplication));

  static const String callbackUrlScheme = 'fluxer';
  static const String ssoCallbackUrl = 'fluxer://auth/sso/callback';

  /// Whether [link] is the [ssoCallbackUrl] redirect carrying the `state` of
  /// [authorizationUrl].
  static bool isSsoCallback(Uri link, {required String authorizationUrl}) {
    final Uri expected = Uri.parse(ssoCallbackUrl);
    final String? state = Uri.parse(authorizationUrl).queryParameters['state'];
    return link.scheme == expected.scheme &&
        link.host == expected.host &&
        link.path == expected.path &&
        state != null &&
        state.isNotEmpty &&
        link.queryParameters['state'] == state;
  }

  final Future<bool> Function() _webViewAvailable;
  final Stream<Uri> _links;
  final Future<bool> Function(Uri url) _launchBrowser;

  /// Signs in at [authorizationUrl] and completes with the first
  /// [callbackUrlScheme] link that [accepts] allows; other links are ignored.
  Future<Uri> authenticate({
    required String authorizationUrl,
    bool Function(Uri link)? accepts,
  }) async {
    bool isCallback(Uri link) =>
        link.isScheme(callbackUrlScheme) && (accepts?.call(link) ?? true);
    final bool linux = defaultTargetPlatform == TargetPlatform.linux;
    if (linux || defaultTargetPlatform == TargetPlatform.windows) {
      final bool webView = await _webViewAvailable();
      // flutter_web_auth_2 opens a WebKitGTK window on Linux, which cannot
      // share a process with the WPE WebKit of flutter_inappwebview.
      if (linux || !webView) {
        final BuildContext? context = rootNavigatorKey.currentContext;
        if (context == null || !context.mounted) {
          throw const SsoAuthCancelledException();
        }
        final Future<Uri?> dialog = webView
            ? showSignInWebViewDialog(
                context,
                url: authorizationUrl,
                callbackScheme: callbackUrlScheme,
                isCallback: isCallback,
              )
            : showSignInBrowserDialog(
                context,
                url: authorizationUrl,
                isCallback: isCallback,
                links: _links,
                launchBrowser: _launchBrowser,
              );
        final Uri? callback = await dialog;
        if (callback == null) {
          throw const SsoAuthCancelledException();
        }
        return callback;
      }
    }
    final Uri callback;
    try {
      callback = Uri.parse(
        await FlutterWebAuth2.authenticate(
          url: authorizationUrl,
          callbackUrlScheme: callbackUrlScheme,
        ),
      );
    } on PlatformException catch (error) {
      if (error.code == 'CANCELED') {
        throw const SsoAuthCancelledException();
      }
      rethrow;
    }
    if (!isCallback(callback)) {
      throw const FormatException('Unexpected sign-in callback');
    }
    return callback;
  }
}
