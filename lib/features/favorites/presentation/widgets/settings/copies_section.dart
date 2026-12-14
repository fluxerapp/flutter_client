import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/help_anchor.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/copies_mobile.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/utils/copies_status.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_section.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesCopiesSection extends ConsumerWidget {
  const FavoritesCopiesSection({super.key});

  static const double _kBodyGap = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FavoritesCopiesState state = ref.watch(favoritesCopiesProvider);
    final FavoritesCopiesNotifier notifier = ref.read(
      favoritesCopiesProvider.notifier,
    );
    final bool showHelp = !ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.selfHosted),
    );
    final FavoritesCopiesConfig config = state.config;
    final String label = state.phone
        ? l10n.favoriteItemsKeepCopiesPhone
        : l10n.favoriteItemsKeepCopies;
    if (isMobileLayout(context)) {
      return FluxerSettingsSection(
        sectionId: 'favorites-copies',
        title: favoritesCopiesHeading(l10n, state),
        children: <Widget>[
          FavoritesCopiesMobileBody(
            state: state,
            label: label,
            description: _description(l10n, state),
            showHelp: showHelp,
          ),
        ],
      );
    }
    return FluxerSettingsSection(
      sectionId: 'favorites-copies',
      title: favoritesCopiesHeading(l10n, state),
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _kBodyGap,
          children: <Widget>[
            FluxerSettingsSwitchItem(
              label: label,
              description: _description(l10n, state),
              value: config.enabled,
              onChanged: notifier.setEnabled,
            ),
            if (config.enabled) ...<Widget>[
              _FolderRow(state: state),
              _Facts(state: state),
              _RemovedNote(showHelp: showHelp, phone: state.phone),
            ],
          ],
        ),
      ],
    );
  }
}

String _description(FluxerLocalizations l10n, FavoritesCopiesState state) {
  final bool showsIntro = state.enabled || state.config.folder == null;
  if (state.phone) {
    return showsIntro
        ? l10n.favoriteItemsKeepCopiesTextPhone
        : l10n.favoriteItemsCopiesTurnedOffPhone;
  }
  return showsIntro
      ? l10n.favoriteItemsKeepCopiesText
      : l10n.favoriteItemsCopiesTurnedOff;
}

class _FolderRow extends ConsumerWidget {
  const _FolderRow({required this.state});

  static const double _kPathMinWidth = 256;

  final FavoritesCopiesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FavoritesCopiesNotifier notifier = ref.read(
      favoritesCopiesProvider.notifier,
    );
    final String folder = state.folder ?? '';
    final List<Widget> buttons = <Widget>[
      if (state.canUseFolders) ...<Widget>[
        FluxerButton.secondary(
          label: l10n.favoriteItemsChooseFolder,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: () =>
              unawaited(notifier.chooseFolder(l10n.favoriteItemsChooseFolder)),
        ),
        FluxerButton.secondary(
          label: l10n.favoriteItemsOpenFolder,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: () => unawaited(notifier.openFolder()),
        ),
      ],
      if (state.phase != FavoritesCopiesPhase.error)
        FluxerButton.secondary(
          label: state.paused
              ? l10n.favoriteItemsCopiesResume
              : l10n.favoriteItemsCopiesPause,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: () => notifier.setPaused(!state.paused),
        ),
    ];
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Widget path = _FolderPath(folder: folder);
        final Widget actions = Wrap(
          spacing: context.layout.s2,
          runSpacing: context.layout.s2,
          children: buttons,
        );
        if (!state.canUseFolders) {
          return buttons.isEmpty
              ? const SizedBox.shrink()
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: actions,
                );
        }
        if (constraints.maxWidth < _kPathMinWidth * 2) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.layout.s2,
            children: <Widget>[path, actions],
          );
        }
        return Row(
          spacing: context.layout.s2,
          children: <Widget>[
            Expanded(child: path),
            actions,
          ],
        );
      },
    );
  }
}

class _FolderPath extends StatelessWidget {
  const _FolderPath({required this.folder});

  final String folder;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final int split = folder.isEmpty
        ? 0
        : (folder.lastIndexOf('/') > folder.lastIndexOf(r'\')
                  ? folder.lastIndexOf('/')
                  : folder.lastIndexOf(r'\')) +
              1;
    final String head = folder.substring(0, split);
    final String tail = folder.substring(split);
    final TextStyle style = context.textStyles.codeText.copyWith(
      color: colors.textSecondary,
      fontSize: 13,
      height: 18 / 13,
    );
    return FluxerTooltip(
      message: folder,
      maxWidth: FluxerTooltipMaxWidth.xl,
      child: Semantics(
        label: folder,
        excludeSemantics: true,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.layout.s3,
            vertical: context.layout.s2,
          ),
          decoration: BoxDecoration(
            color: fluxerFormSurfaceBackground(context),
            borderRadius: context.layout.radiusMd,
            border: Border.all(color: colors.backgroundModifierAccent),
          ),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) => Row(
              children: <Widget>[
                Flexible(
                  child: Text(
                    head,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                  child: Text(
                    tail,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Facts extends StatelessWidget {
  const _Facts({required this.state});

  static const double _kMinColumn = 128;
  static const double _kGap = 12;

  final FavoritesCopiesState state;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final List<FavoritesCopiesFact> facts = favoritesCopiesFacts(l10n, state);
    final bool light = Theme.of(context).brightness == Brightness.light;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int columns =
            ((constraints.maxWidth + _kGap) / (_kMinColumn + _kGap))
                .floor()
                .clamp(1, facts.length);
        final double width =
            (constraints.maxWidth - _kGap * (columns - 1)) / columns;
        return Wrap(
          spacing: _kGap,
          runSpacing: _kGap,
          children: <Widget>[
            for (final FavoritesCopiesFact fact in facts)
              SizedBox(
                width: width,
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: <Widget>[
                      Text(
                        fact.label,
                        style: context.textStyles.bodySmall.copyWith(
                          color: light
                              ? colors.textSecondary
                              : colors.textTertiary,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        fact.value,
                        style: context.textStyles.bodyMedium.copyWith(
                          color: colors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _RemovedNote extends StatelessWidget {
  const _RemovedNote({required this.showHelp, required this.phone});

  final bool showHelp;
  final bool phone;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      fontSize: 13,
      height: 20 / 13,
    );
    return Text.rich(
      TextSpan(
        style: style,
        children: <InlineSpan>[
          TextSpan(
            text: phone
                ? l10n.favoriteItemsCopiesRemovedNotePhone
                : l10n.favoriteItemsCopiesRemovedNote,
          ),
          if (showHelp) ...<InlineSpan>[
            const TextSpan(text: ' '),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: FluxerTextLink(
                text: l10n.favoriteItemsLearnMore,
                url: favoritesHelpUrl(FavoritesHelpAnchor.copies),
                style: style.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
