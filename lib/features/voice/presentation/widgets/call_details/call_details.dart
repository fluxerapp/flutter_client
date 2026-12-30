import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/connection_tab.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_tabs.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_tab.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/direct_controls.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceCallDetails extends ConsumerStatefulWidget {
  const VoiceCallDetails({
    this.onClose,
    this.initialTab = CallDetailsTab.connection,
    super.key,
  });

  final VoidCallback? onClose;
  final CallDetailsTab initialTab;

  @override
  ConsumerState<VoiceCallDetails> createState() => _VoiceCallDetailsState();
}

class _VoiceCallDetailsState extends ConsumerState<VoiceCallDetails> {
  static const double _kWidth = 320;
  static const double _kMaxHeight = 576;
  static const double _kHeaderHeight = 48;
  static const double _kPadding = 16;

  late CallDetailsTab _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final bool hasPrivacy = ref.watch(
      callPrivacyProvider.select((privacy) => privacy != null),
    );
    final CallDetailsTab tab = hasPrivacy ? _tab : CallDetailsTab.connection;
    final VoidCallback? onClose = widget.onClose;
    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (hasPrivacy || onClose != null)
          _header(context, tab, hasPrivacy: hasPrivacy),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(_kPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: switch (tab) {
                CallDetailsTab.connection => <Widget>[
                  const CallConnectionTab(),
                  if (!hasPrivacy) const DirectControls(compact: true),
                ],
                CallDetailsTab.privacy => const <Widget>[
                  CallPrivacyTab(),
                  DirectControls(compact: true),
                ],
              },
            ),
          ),
        ),
      ],
    );
    if (onClose == null) {
      return content;
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: _kWidth,
        maxWidth: _kWidth,
        maxHeight: _kMaxHeight,
      ),
      child: content,
    );
  }

  Widget _header(
    BuildContext context,
    CallDetailsTab tab, {
    required bool hasPrivacy,
  }) {
    final VoidCallback? onClose = widget.onClose;
    return Container(
      constraints: const BoxConstraints(minHeight: _kHeaderHeight),
      padding: const EdgeInsetsDirectional.only(start: _kPadding, end: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: hasPrivacy
                ? CallDetailsTabs(
                    selected: tab,
                    onSelected: (CallDetailsTab next) =>
                        setState(() => _tab = next),
                  )
                : Semantics(
                    header: true,
                    child: Text(
                      FluxerLocalizations.of(context).voiceConnectionTitle,
                      style: context.textStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.textPrimary,
                      ),
                    ),
                  ),
          ),
          if (onClose != null)
            FluxerButton.desktop(
              icon: PhosphorIconsBold.x,
              semanticLabel: MaterialLocalizations.of(
                context,
              ).closeButtonTooltip,
              onPressed: onClose,
            ),
        ],
      ),
    );
  }
}
