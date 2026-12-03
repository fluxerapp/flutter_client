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

  final Future<bool> Function() _webViewAvailable;
  final Stream<Uri> _links;
  final Future<bool> Function(Uri url) _launchBrowser;

  Future<Uri> authenticate({required String authorizationUrl}) async {
    if (defaultTargetPlatform == TargetPlatform.linux) {
      // flutter_web_auth_2 opens a WebKitGTK window on Linux, which cannot
      // share a process with the WPE WebKit of flutter_inappwebview.
      final BuildContext context = rootNavigatorKey.currentContext!;
      final bool webView = await _webViewAvailable();
      if (!context.mounted) {
        throw const SsoAuthCancelledException();
      }
      final Future<Uri?> dialog = webView
          ? showSignInWebViewDialog(
              context,
              url: authorizationUrl,
              callbackScheme: callbackUrlScheme,
            )
          : showSignInBrowserDialog(
              context,
              url: authorizationUrl,
              callbackScheme: callbackUrlScheme,
              links: _links,
              launchBrowser: _launchBrowser,
            );
      final Uri? callback = await dialog;
      if (callback == null) {
        throw const SsoAuthCancelledException();
      }
      return callback;
    }
    try {
      final String result = await FlutterWebAuth2.authenticate(
        url: authorizationUrl,
        callbackUrlScheme: callbackUrlScheme,
      );
      return Uri.parse(result);
    } on PlatformException catch (error) {
      if (error.code == 'CANCELED') {
        throw const SsoAuthCancelledException();
      }
      rethrow;
    }
  }
}
