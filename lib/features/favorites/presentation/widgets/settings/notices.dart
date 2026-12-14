import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/help_anchor.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/copies_status.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesSettingsNotices extends ConsumerWidget {
  const FavoritesSettingsNotices({super.key});

  static const double _kGap = 12;
  static const double _kBottom = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FavoritesCopiesState state = ref.watch(favoritesCopiesProvider);
    final List<FavoriteItem> missing = ref.watch(
      favoritesMissingWithCopyProvider,
    );
    final bool mobile = isMobileLayout(context);
    if (!ref.watch(favoritesCopiesHasNoticesProvider(mobile))) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: _kBottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _kGap,
        children: <Widget>[
          if (favoritesCopiesShowsStatusStrip(state, mobile: mobile))
            _StatusStrip(state: state),
          if (missing.isNotEmpty || state.restoring != null)
            _RestoreBanner(state: state, missing: missing),
        ],
      ),
    );
  }
}

class _StatusStrip extends ConsumerWidget {
  const _StatusStrip({required this.state});

  static const double _kIconSize = 20;

  final FavoritesCopiesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final FavoritesCopiesNotifier notifier = ref.read(
      favoritesCopiesProvider.notifier,
    );
    final FavoritesCopiesStatusText text = favoritesCopiesStatusText(
      l10n,
      state,
      long: true,
    );
    if (state.phase == FavoritesCopiesPhase.error) {
      return FluxerWarningAlert(
        title: text.title,
        message: text.detail,
        actions: <Widget>[
          if (state.error == FavoritesCopiesError.diskFull ||
              !state.canUseFolders)
            FluxerButton.secondary(
              label: l10n.favoriteItemsTryAgain,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: () => unawaited(notifier.retry()),
            )
          else
            FluxerButton.secondary(
              label: l10n.favoriteItemsChooseFolder,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: () => unawaited(
                notifier.chooseFolder(l10n.favoriteItemsChooseFolder),
              ),
            ),
        ],
      );
    }
    final bool ok = state.phase == FavoritesCopiesPhase.upToDate;
    final bool light = Theme.of(context).brightness == Brightness.light;
    return Row(
      spacing: context.layout.s3,
      children: <Widget>[
        _StatusIcon(
          icon: favoritesCopiesStatusIcon(state.phase),
          busy: text.busy,
          color: ok ? colors.statusOnline : colors.textPrimaryMuted,
          size: _kIconSize,
        ),
        Expanded(
          child: Semantics(
            container: true,
            liveRegion: !text.busy,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: <Widget>[
                Text(
                  text.title,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 20 / 14,
                  ),
                ),
                Text(
                  text.detail,
                  style: context.textStyles.bodySmall.copyWith(
                    color: light ? colors.textSecondary : colors.textTertiary,
                    fontSize: 13,
                    height: 18 / 13,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state.canUseFolders)
          FluxerButton.secondary(
            label: l10n.favoriteItemsOpenFolder,
            size: FluxerButtonSize.small,
            fitContent: true,
            onPressed: () => unawaited(notifier.openFolder()),
          ),
      ],
    );
  }
}

class _StatusIcon extends StatefulWidget {
  const _StatusIcon({
    required this.icon,
    required this.busy,
    required this.color,
    required this.size,
  });

  final IconData icon;
  final bool busy;
  final Color color;
  final double size;

  @override
  State<_StatusIcon> createState() => _StatusIconState();
}

class _StatusIconState extends State<_StatusIcon>
    with SingleTickerProviderStateMixin {
  static const Duration _kTurn = Duration(seconds: 1);

  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: _kTurn,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(_StatusIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    final bool reduced =
        context.motion.slow <= FluxerMotionTheme.suppressedDuration;
    if (widget.busy && !reduced) {
      if (!_spin.isAnimating) {
        _spin.repeat();
      }
    } else {
      _spin
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RotationTransition(
      turns: _spin,
      child: PhosphorIcon(widget.icon, size: widget.size, color: widget.color),
    ),
  );
}

class _RestoreBanner extends ConsumerWidget {
  const _RestoreBanner({required this.state, required this.missing});

  final FavoritesCopiesState state;
  final List<FavoriteItem> missing;

  Future<void> _restoreAll(WidgetRef ref, FluxerLocalizations l10n) async {
    final Toast toasts = ref.read(toastProvider.notifier);
    final int restored = await ref
        .read(favoritesCopiesProvider.notifier)
        .restoreAll(l10n);
    if (restored > 0) {
      toasts.show(
        FluxerToast(
          message: l10n.favoriteItemsRestoredFiles(restored),
          variant: FluxerToastVariant.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ({int done, int total})? restoring = state.restoring;
    final bool showHelp = !ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.selfHosted),
    );
    return FluxerWarningAlert(
      title: l10n.favoriteItemsRestoreBannerTitle,
      message: state.phone
          ? l10n.favoriteItemsRestoreBannerPhone(missing.length)
          : l10n.favoriteItemsRestoreBanner(missing.length),
      actions: <Widget>[
        FluxerButton.secondary(
          label: restoring == null
              ? l10n.favoriteItemsRestoreAll
              : l10n.favoriteItemsRestoring(restoring.done, restoring.total),
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: restoring == null
              ? () => unawaited(_restoreAll(ref, l10n))
              : null,
        ),
        if (showHelp)
          Padding(
            padding: EdgeInsets.symmetric(vertical: context.layout.s2),
            child: FluxerTextLink(
              text: l10n.favoriteItemsLearnMore,
              url: favoritesHelpUrl(FavoritesHelpAnchor.fileMissing),
              style: context.textStyles.bodySmall.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
