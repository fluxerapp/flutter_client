import 'dart:async';

import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

/// Opens [url] with [launchBrowser] and completes with the first [links] URL
/// in [callbackScheme], or with null when the user cancels or the browser
/// cannot be opened.
Future<Uri?> showSignInBrowserDialog(
  BuildContext context, {
  required String url,
  required String callbackScheme,
  required Stream<Uri> links,
  required Future<bool> Function(Uri url) launchBrowser,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerModal.show<Uri>(
    context,
    title: l10n.logIn,
    description: l10n.signInFinishInBrowser,
    useRootNavigator: true,
    actionsBuilder: (pop) => [
      TextButton(onPressed: () => pop(), child: Text(l10n.cancel)),
    ],
    builder: (dialogContext, _) => _BrowserCallbackListener(
      url: Uri.parse(url),
      callbackScheme: callbackScheme,
      links: links,
      launchBrowser: launchBrowser,
    ),
  );
}

class _BrowserCallbackListener extends StatefulWidget {
  const _BrowserCallbackListener({
    required this.url,
    required this.callbackScheme,
    required this.links,
    required this.launchBrowser,
  });

  final Uri url;
  final String callbackScheme;
  final Stream<Uri> links;
  final Future<bool> Function(Uri url) launchBrowser;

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
      if (link.isScheme(widget.callbackScheme)) {
        _finish(link);
      }
    });
    unawaited(_launch());
  }

  Future<void> _launch() async {
    if (!await widget.launchBrowser(widget.url)) {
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
