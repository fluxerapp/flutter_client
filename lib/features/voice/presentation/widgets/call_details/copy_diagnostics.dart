import 'dart:async';

import 'package:fluxer_app/features/voice/utils/diagnostics_report.dart';
import 'package:fluxer_app/material_ui.dart';

typedef CopyDiagnosticsBuilder =
    Widget Function(
      BuildContext context,
      VoidCallback copy, {
      required bool isCopied,
    });

class CopyDiagnostics extends StatefulWidget {
  const CopyDiagnostics({required this.builder, super.key});

  final CopyDiagnosticsBuilder builder;

  @override
  State<CopyDiagnostics> createState() => _CopyDiagnosticsState();
}

class _CopyDiagnosticsState extends State<CopyDiagnostics> {
  static const Duration _kCopiedShown = Duration(seconds: 2);

  Timer? _reset;
  bool _isBusy = false;
  bool _isCopied = false;

  Future<void> _copy() async {
    if (_isBusy) {
      return;
    }
    _isBusy = true;
    try {
      await copyVoiceDiagnostics(context);
    } finally {
      _isBusy = false;
    }
    if (!mounted) {
      return;
    }
    _reset?.cancel();
    setState(() => _isCopied = true);
    _reset = Timer(_kCopiedShown, () => setState(() => _isCopied = false));
  }

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, () => unawaited(_copy()), isCopied: _isCopied);
}
