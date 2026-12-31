import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_reveal.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/audio_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/connection_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/copy_diagnostics.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_icon_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/health_header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/scroll_fade.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/streams_card.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_streams_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/tone_color.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceCallDetails extends ConsumerStatefulWidget {
  const VoiceCallDetails({this.onClose, super.key});

  static const BorderRadius kBorderRadius = BorderRadius.all(
    Radius.circular(10),
  );

  final VoidCallback? onClose;

  @override
  ConsumerState<VoiceCallDetails> createState() => _VoiceCallDetailsState();
}

class _VoiceCallDetailsState extends ConsumerState<VoiceCallDetails> {
  static const double _kWidth = 320;
  static const double _kViewHeight = 400;
  static const double _kAlertWeight = 0.75;
  static const double _kViewSlide = 24;
  static const String _kScrollKey = 'call-details';

  bool _showsPrivacy = false;
  ConnectionDisplay? _last;

  @override
  void initState() {
    super.initState();
    ref
      ..listenManual(connectionDisplayProvider, (_, ConnectionDisplay? next) {
        if (next == null) {
          _close();
        }
      })
      ..listenManual(
        localStreamsProvider.select((LocalStreams streams) => streams.screen),
        (_, bool isSharing) {
          if (isSharing) {
            widget.onClose?.call();
          }
        },
      );
  }

  void _close() {
    if (!mounted) {
      return;
    }
    switch (widget.onClose) {
      case final VoidCallback onClose:
        onClose();
      case null:
        Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ConnectionDisplay? display =
        ref.watch(connectionDisplayProvider) ?? _last;
    if (display == null) {
      return const SizedBox.shrink();
    }
    _last = display;
    final VoidCallback? onClose = widget.onClose;
    final Color color = connectionToneColor(
      context,
      display.tone,
      alertWeight: _kAlertWeight,
    );
    final CallPrivacy? privacy = ref.watch(callPrivacyProvider);
    final bool showsPrivacy = _showsPrivacy && privacy != null;
    final Widget view = FluxerFadeSwitcher(
      value: showsPrivacy,
      alignment: Alignment.topCenter,
      offset: Offset(
        showsPrivacy == (Directionality.of(context) == TextDirection.ltr)
            ? _kViewSlide
            : -_kViewSlide,
        0,
      ),
      child: showsPrivacy
          ? CallPrivacyView(onBack: () => setState(() => _showsPrivacy = false))
          : _overview(context, display, color, privacy),
    );
    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        CallHealthHeader(
          display: display,
          color: color,
          actions: _actions(context, onClose),
        ),
        Flexible(
          child: onClose == null
              ? view
              : SizedBox(height: _kViewHeight, child: view),
        ),
      ],
    );
    if (onClose == null) {
      return content;
    }
    return SizedBox(
      width: _kWidth,
      child: ClipRRect(
        borderRadius: VoiceCallDetails.kBorderRadius,
        child: content,
      ),
    );
  }

  List<Widget> _actions(BuildContext context, VoidCallback? onClose) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return <Widget>[
      CopyDiagnostics(
        builder:
            (
              BuildContext context,
              VoidCallback copy, {
              required bool isCopied,
            }) => CallDetailsIconButton(
              icon: isCopied ? PhosphorIconsBold.check : PhosphorIconsBold.copy,
              label: isCopied
                  ? l10n.giftSettingsCopied
                  : l10n.voiceDiagnosticsCopy,
              color: isCopied ? context.colors.statusOnline : null,
              onPressed: copy,
            ),
      ),
      if (onClose != null)
        CallDetailsIconButton(
          icon: PhosphorIconsBold.x,
          label: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: onClose,
        ),
    ];
  }

  Widget _overview(
    BuildContext context,
    ConnectionDisplay display,
    Color color,
    CallPrivacy? privacy,
  ) {
    final LocalStreams streams = ref.watch(localStreamsProvider);
    final double gap = context.layout.s2;
    final double side = context.layout.s3;
    Widget reveal(Widget? card) => FluxerReveal(
      child: card == null
          ? null
          : Padding(
              padding: EdgeInsets.only(top: gap),
              child: card,
            ),
    );
    return CallDetailsScrollFade(
      child: SingleChildScrollView(
        key: const PageStorageKey<String>(_kScrollKey),
        padding: EdgeInsets.fromLTRB(
          side,
          context.layout.s1,
          side,
          side + FluxerBottomSheet.scrollBottomPaddingOf(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            CallConnectionCard(
              display: display,
              color: color,
              failureAction: _failureAction(context),
            ),
            SizedBox(height: gap),
            CallAudioCard(onClose: widget.onClose),
            reveal(
              privacy == null
                  ? null
                  : CallPrivacyCard(
                      privacy: privacy,
                      onOpen: () => setState(() => _showsPrivacy = true),
                    ),
            ),
            reveal(streams.isEmpty ? null : CallStreamsCard(streams: streams)),
          ],
        ),
      ),
    );
  }

  Widget _failureAction(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (widget.onClose == null) {
      return FluxerButton.primary(
        label: l10n.voiceConnectionRetry,
        size: FluxerButtonSize.compact,
        fitContent: true,
        onPressed: () => unawaited(
          ref.read(voiceSessionProvider.notifier).retryFailedVoiceConnection(),
        ),
      );
    }
    return CopyDiagnostics(
      builder:
          (BuildContext context, VoidCallback copy, {required bool isCopied}) =>
              FluxerButton.secondary(
                label: isCopied
                    ? l10n.giftSettingsCopied
                    : l10n.voiceDiagnosticsCopy,
                size: FluxerButtonSize.compact,
                fitContent: true,
                onPressed: copy,
              ),
    );
  }
}
