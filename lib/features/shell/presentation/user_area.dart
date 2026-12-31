import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/user_area_popout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_area_controls/user_area_controls.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_reveal.dart';
import 'package:fluxer_app/features/ui/input_hold/fluxer_cleared_on_input.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/connection_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/connection_status.dart';
import 'package:fluxer_app/features/voice/providers/connection_display_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';
import 'package:fluxer_app/shared/widgets/custom_status_display.dart';

class UserArea extends ConsumerStatefulWidget {
  final VoidCallback? onSettingsTap;

  const UserArea({this.onSettingsTap, super.key});

  @override
  ConsumerState<UserArea> createState() => _UserAreaState();
}

class _UserAreaState extends ConsumerState<UserArea> {
  final GlobalKey _voiceKey = GlobalKey();
  double? _voiceHeight;
  String? _lastStage;
  bool _endedStageSlot = false;
  bool _showsEngine = false;

  double? _currentVoiceHeight() {
    final RenderObject? box = _voiceKey.currentContext?.findRenderObject();
    return box is RenderBox && box.hasSize ? box.size.height : null;
  }

  void _measureVoice() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final double? height = _currentVoiceHeight();
      if (mounted && height != null) {
        _voiceHeight = height;
      }
    });
  }

  Widget? _voicePanel({required bool connected}) {
    if (connected) {
      _measureVoice();
      return KeyedSubtree(
        key: _voiceKey,
        child: _showsEngine
            ? const VoiceConnectionPanel()
            : const VoiceConnectionStatus(),
      );
    }
    if (!_endedStageSlot) {
      return null;
    }
    return _StageEndedSlot(height: _voiceHeight ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onSettingsTap = widget.onSettingsTap;
    final ({bool shown, String? channelId}) session = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState state) => (
          shown: state.showDesktopVoiceConnectionSection,
          channelId: state.channelId,
        ),
      ),
    );
    final String? channelId = session.channelId;
    final bool draftHidden =
        channelId != null && ref.watch(stageHidesConnectionProvider(channelId));
    final bool stageSession = ref.watch(stageSessionChannelProvider) != null;
    final bool wide = isWideLayout(context);
    final bool hasVoiceConnection = wide && session.shown && !draftHidden;
    if (hasVoiceConnection) {
      _showsEngine = ref.watch(showsEnginePanelProvider);
      _lastStage = stageSession ? channelId : null;
      _endedStageSlot = false;
    } else if (_lastStage case final String ended) {
      _lastStage = null;
      _voiceHeight = _currentVoiceHeight() ?? _voiceHeight;
      if (wide &&
          _voiceHeight != null &&
          ref.read(stageHasEndedProvider(ended))) {
        _endedStageSlot = true;
      }
    }
    final Widget? voicePanel = _voicePanel(connected: hasVoiceConnection);
    final layout = context.layout;
    final colors = context.colors;
    if (usesDesktopPointerUi(context)) {
      return FluxerClearedOnInput(
        active: _endedStageSlot,
        onCleared: () => setState(() => _endedStageSlot = false),
        child: _DesktopUserArea(
          voicePanel: voicePanel,
          animates: _showsEngine,
          controls: UserAreaControls(onSettingsTap: onSettingsTap),
        ),
      );
    }
    final user = ref.watch(userSettingsViewModelProvider);
    final double verticalPadding =
        (layout.userAreaHeight - kUserAreaContentHeight) / 2;

    return FluxerClearedOnInput(
      active: _endedStageSlot,
      onCleared: () => setState(() => _endedStageSlot = false),
      child: ColoredBox(
        color: colors.panelControlBg,
        child: SafeArea(
          top: false,
          left: false,
          right: false,
          bottom: isWideLayout(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const UserAreaDivider(),
              _VoicePanelSlot(
                panel: voicePanel,
                animates: _showsEngine,
                divider: const UserAreaDivider(),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  layout.s4,
                  verticalPadding,
                  layout.s4,
                  verticalPadding,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: layout.radiusMd,
                        child: InkWell(
                          borderRadius: layout.radiusMd,
                          hoverColor: colors.textPrimary.withValues(
                            alpha: 0.03,
                          ),
                          onTap: () =>
                              unawaited(UserAreaPopout.show(context, ref)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: layout.s2,
                            ),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minHeight: kUserAreaContentHeight,
                              ),
                              child: Row(
                                children: <Widget>[
                                  FluxerAvatar.userPresence(
                                    fallbackText: user.displayName,
                                    userId: user.userId,
                                    imageUrl: user.avatarUrl,
                                    avatarColor: user.avatarColor,
                                    size: 36,
                                    semanticLabel: user.displayName,
                                  ),
                                  SizedBox(width: layout.s2),
                                  Expanded(
                                    child: ExcludeSemantics(
                                      child: Text(
                                        user.displayName,
                                        style: context.textStyles.label
                                            .copyWith(height: 18 / 14),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: layout.s3),
                    UserAreaControls(onSettingsTap: onSettingsTap),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopUserArea extends StatelessWidget {
  const _DesktopUserArea({
    required this.voicePanel,
    required this.animates,
    required this.controls,
  });

  final Widget? voicePanel;
  final bool animates;
  final Widget controls;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final double avatarLead = math.max(
      kUserAreaDesktopInnerInset,
      layout.guildListWidth / 2 -
          kUserAreaDesktopBoxInset -
          kUserAreaDesktopContentHeight / 2,
    );
    return ColoredBox(
      color: colors.backgroundSecondary,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          kUserAreaDesktopBoxInset,
          0,
          kUserAreaDesktopBoxInset,
          kUserAreaDesktopBoxInset + 1,
        ),
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: layout.radiusLg,
            border: Border.all(color: colors.floatingSurfaceRingColor),
          ),
          child: ClipRRect(
            borderRadius: layout.radiusLg,
            child: ColoredBox(
              color: colors.panelControlBg,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _VoicePanelSlot(
                    panel: voicePanel,
                    animates: animates,
                    divider: Container(
                      height: 1,
                      color: colors.floatingSurfaceRingColorStrong,
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: kUserAreaDesktopBoxHeight,
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        avatarLead,
                        0,
                        kUserAreaDesktopInnerInset,
                        0,
                      ),
                      child: Row(
                        children: <Widget>[
                          const Expanded(child: _DesktopUserIdentityButton()),
                          SizedBox(width: layout.s3 + layout.s3),
                          controls,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VoicePanelSlot extends StatelessWidget {
  const _VoicePanelSlot({
    required this.panel,
    required this.animates,
    required this.divider,
  });

  final Widget? panel;
  final bool animates;
  final Widget divider;

  @override
  Widget build(BuildContext context) {
    final Widget? panel = this.panel;
    final Widget? content = panel == null
        ? null
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[panel, divider],
          );
    return animates
        ? FluxerReveal(alignment: Alignment.bottomCenter, child: content)
        : content ?? const SizedBox.shrink();
  }
}

class _DesktopUserIdentityButton extends ConsumerStatefulWidget {
  const _DesktopUserIdentityButton();

  @override
  ConsumerState<_DesktopUserIdentityButton> createState() =>
      _DesktopUserIdentityButtonState();
}

class _DesktopUserIdentityButtonState
    extends ConsumerState<_DesktopUserIdentityButton> {
  bool _open = false;

  Future<void> _openPopout() async {
    setState(() => _open = true);
    try {
      await UserAreaPopout.show(context, ref);
    } finally {
      if (mounted) {
        setState(() => _open = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final (
      String userId,
      String displayName,
      String username,
      String discriminator,
      String? avatarUrl,
      int? avatarColor,
    ) = ref.watch(
      userSettingsViewModelProvider.select(
        (UserSettingsViewState s) => (
          s.userId,
          s.displayName,
          s.username,
          s.discriminator,
          s.avatarUrl,
          s.avatarColor,
        ),
      ),
    );
    final String status =
        ref.watch(userSettingsStatusProvider)?.status ?? 'online';
    final String? customStatus = ref.watch(
      userPresenceProvider(
        userId,
      ).select((UserPresence? presence) => presence?.customStatus),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final TextStyle statusStyle = context.textStyles.label.copyWith(
      color: fluxerDesktopSubtleText(colors),
      fontSize: 11,
      fontWeight: FontWeight.w500,
      height: 14 / 11,
    );
    final Widget defaultState = hasVisibleCustomStatus(customStatus)
        ? CustomStatusDisplay(
            stored: customStatus,
            maxLines: 1,
            emojiSize: 14,
            textStyle: statusStyle,
          )
        : Text(
            presenceStatusLabel(status, l10n),
            style: statusStyle,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
          );
    final Widget hoveredState = Text(
      formatUserTag(username, discriminator, uniqueUsernames: true),
      style: statusStyle,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
    final Widget avatar = FluxerAvatar.userPresence(
      fallbackText: displayName,
      userId: userId,
      imageUrl: avatarUrl,
      avatarColor: avatarColor,
      size: kUserAreaDesktopContentHeight,
    );
    final Widget name = Text(
      displayName,
      style: context.textStyles.label.copyWith(
        color: colors.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 18 / 14,
      ),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
    final BorderRadius hoverRadius = BorderRadius.circular(
      layout.radiusMd.topLeft.x + layout.s1,
    );
    return FluxerTappable(
      onTap: () => unawaited(_openPopout()),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool rolled = _open || states.contains(WidgetState.hovered);
        return SizedBox(
          height: kUserAreaDesktopContentHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned(
                left: -layout.s1,
                top: -layout.s1,
                right: -layout.s1,
                bottom: -layout.s1,
                child: AnimatedContainer(
                  duration: context.motion.panel,
                  curve: Curves.ease,
                  decoration: BoxDecoration(
                    color: rolled
                        ? fluxerCssColorMix(
                            colors.textPrimary,
                            Colors.transparent,
                            0.03,
                          )
                        : Colors.transparent,
                    borderRadius: hoverRadius,
                  ),
                ),
              ),
              Row(
                children: <Widget>[
                  avatar,
                  SizedBox(width: layout.s2),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        name,
                        _UserAreaHoverRoll(
                          rolled: rolled,
                          height: 14,
                          defaultChild: defaultState,
                          hoveredChild: hoveredState,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _UserAreaHoverRoll extends StatelessWidget {
  const _UserAreaHoverRoll({
    required this.rolled,
    required this.height,
    required this.defaultChild,
    required this.hoveredChild,
  });

  final bool rolled;
  final double height;
  final Widget defaultChild;
  final Widget hoveredChild;

  @override
  Widget build(BuildContext context) {
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    const double travel = 1.07;
    return SizedBox(
      height: height,
      child: ClipRect(
        child: Stack(
          children: <Widget>[
            AnimatedSlide(
              offset: Offset(0, rolled ? travel : 0),
              duration: duration,
              curve: Curves.ease,
              child: AnimatedOpacity(
                opacity: rolled ? 0 : 1,
                duration: duration,
                curve: Curves.ease,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: defaultChild,
                ),
              ),
            ),
            AnimatedSlide(
              offset: Offset(0, rolled ? 0 : travel),
              duration: duration,
              curve: Curves.ease,
              child: AnimatedOpacity(
                opacity: rolled ? 1 : 0,
                duration: duration,
                curve: Curves.ease,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: hoveredChild,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StageEndedSlot extends StatelessWidget {
  const _StageEndedSlot({required this.height});

  final double height;

  static const double _kFontSize = 14;
  static const double _kLineHeight = 18;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: context.layout.s3),
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        FluxerLocalizations.of(context).stageEnded,
        style: context.textStyles.bodyMedium.copyWith(
          color: context.colors.textSecondary,
          fontSize: _kFontSize,
          fontWeight: FontWeight.w600,
          height: _kLineHeight / _kFontSize,
        ),
      ),
    );
  }
}
