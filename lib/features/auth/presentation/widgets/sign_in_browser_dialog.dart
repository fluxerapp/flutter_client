import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SignInBrowserLaunchException implements Exception {
  const SignInBrowserLaunchException();
}

/// Opens [url] with [launchBrowser] and completes with the first [links] URL
/// that [isCallback] accepts, or with null when the user cancels. Throws
/// [SignInBrowserLaunchException] when the browser cannot be opened.
Future<Uri?> showSignInBrowserDialog(
  BuildContext context, {
  required String url,
  required bool Function(Uri link) isCallback,
  required Stream<Uri> links,
  required Future<bool> Function(Uri url) launchBrowser,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  bool launchFailed = false;
  final Uri? callback = await FluxerModal.show<Uri>(
    context,
    title: l10n.logIn,
    description: l10n.signInFinishInBrowser,
    useRootNavigator: true,
    actionsBuilder: (pop) => [
      TextButton(onPressed: () => pop(), child: Text(l10n.cancel)),
    ],
    builder: (dialogContext, _) => _BrowserCallbackListener(
      url: Uri.parse(url),
      isCallback: isCallback,
      links: links,
      launchBrowser: launchBrowser,
      onLaunchFailed: () => launchFailed = true,
    ),
  );
  if (launchFailed) {
    throw const SignInBrowserLaunchException();
  }
  return callback;
}

class _BrowserCallbackListener extends StatefulWidget {
  const _BrowserCallbackListener({
    required this.url,
    required this.isCallback,
    required this.links,
    required this.launchBrowser,
    required this.onLaunchFailed,
  });

  final Uri url;
  final bool Function(Uri link) isCallback;
  final Stream<Uri> links;
  final Future<bool> Function(Uri url) launchBrowser;
  final VoidCallback onLaunchFailed;

  @override
  State<_BrowserCallbackListener> createState() =>
      _BrowserCallbackListenerState();
}

class _BrowserCallbackListenerState extends State<_BrowserCallbackListener> {
  StreamSubscription<Uri>? _subscription;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _subscription = widget.links.listen((Uri link) {
      if (widget.isCallback(link)) {
        _finish(link);
      }
    });
    unawaited(_launch());
  }

  Future<void> _launch() async {
    bool launched;
    try {
      launched = await widget.launchBrowser(widget.url);
    } on Object catch (error) {
      // url_launcher_linux throws instead of returning false.
      talker.warning('[SignIn] Opening the browser failed: $error');
      launched = false;
    }
    if (!launched && !_finished && mounted) {
      widget.onLaunchFailed();
      _finish(null);
    }
  }

  void _finish(Uri? link) {
    if (_finished || !mounted) {
      return;
    }
    _finished = true;
    Navigator.of(context).pop(link);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
