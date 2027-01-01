import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_display_utils.dart';
import 'package:fluxer_app/features/soundboard/domain/selection.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/waveform.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/soundboard/utils/seconds_label.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_sheet_actions.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_size.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

typedef SoundSourceLoader = Future<SoundSource?> Function(Uint8List bytes);
typedef TrimmedSound = ({SoundClip clip, Uint8List ogg});

final soundSourceProvider = Provider<SoundSourceLoader>(
  (Ref ref) =>
      (Uint8List bytes) =>
          SoundSource.load(bytes, bins: SoundTrimWaveform.kBins),
);

Future<TrimmedSound?> showSoundTrimSheet(
  BuildContext context, {
  required String fileName,
  required Uint8List bytes,
}) => FluxerBottomSheet.show<TrimmedSound>(
  context,
  title: FluxerLocalizations.of(context).soundboardTrimTitle,
  bottomGap: false,
  reserveBottomInset: false,
  desktop: const FluxerDesktopPresentation(modalSize: FluxerModalSize.small),
  builder: (BuildContext context, VoidCallback close) =>
      SoundTrimForm(fileName: fileName, bytes: bytes),
);

class SoundTrimForm extends ConsumerStatefulWidget {
  const SoundTrimForm({required this.fileName, required this.bytes, super.key});

  final String fileName;
  final Uint8List bytes;

  @override
  ConsumerState<SoundTrimForm> createState() => _SoundTrimFormState();
}

class _SoundTrimFormState extends ConsumerState<SoundTrimForm>
    with SingleTickerProviderStateMixin {
  static const double _kGap = 16;
  static const double _kLoadingHeight = 96;
  static const double _kSmallSize = 12;

  late final AnimationController _playhead = AnimationController(
    vsync: this,
    animationBehavior: AnimationBehavior.preserve,
  )..addStatusListener(_handlePlayhead);
  SoundSource? _source;
  SoundSelection? _selection;
  SoundPlayback? _playback;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _playback?.stop();
    _playhead.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    SoundSource? source;
    try {
      source = await ref.read(soundSourceProvider)(widget.bytes);
    } on Object catch (error, stackTrace) {
      talker.warning('[Soundboard] Could not read a file', error, stackTrace);
    }
    if (!mounted) {
      return;
    }
    setState(() {
      if (source == null) {
        _error = FluxerLocalizations.of(context).soundboardTrimDecodeFailed;
      } else {
        _source = source;
        _selection = SoundSelection.initial(source.clip.duration);
      }
    });
  }

  void _handlePlayhead(AnimationStatus status) {
    if (status.isCompleted) {
      _stop();
    }
  }

  void _stop() {
    _playback?.stop();
    _playback = null;
    _playhead.value = 0;
    if (mounted) {
      setState(() {});
    }
  }

  void _togglePlayback() {
    if (_playback != null) {
      _stop();
      return;
    }
    final SoundSelection selection = _selection!;
    final SoundPlayback? playback = ref
        .read(soundboardPlaybackProvider)
        .previewClip(_source!.clip.range(selection.start, selection.end), 1);
    if (playback != null) {
      setState(() => _playback = playback);
      _playhead
        ..duration = selection.length
        ..forward(from: 0);
    }
  }

  void _change(SoundSelection selection) {
    if (_playback != null) {
      _stop();
    }
    setState(() {
      _selection = selection;
      _error = null;
    });
  }

  Future<void> _confirm() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SoundSelection selection = _selection!;
    final SoundClip clip = _source!.clip.range(selection.start, selection.end);
    setState(() {
      _submitting = true;
      _error = null;
    });
    Uint8List? ogg;
    try {
      ogg = await clip.encode();
    } on Object catch (error, stackTrace) {
      talker.warning('[Soundboard] Could not encode', error, stackTrace);
    }
    if (!mounted) {
      return;
    }
    if (ogg != null && ogg.length <= kSoundMaxBytes) {
      Navigator.of(context).pop((clip: clip, ogg: ogg));
      return;
    }
    setState(() {
      _submitting = false;
      _error = ogg == null
          ? l10n.soundboardTrimDecodeFailed
          : l10n.soundboardTrimTooLarge(
              formatAttachmentByteSize(kSoundMaxBytes) ?? '',
            );
    });
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    final layout = context.layout;
    final TextStyle small = context.textStyles.bodySmall.copyWith(
      fontSize: _kSmallSize,
      height: 1.4,
      color: colors.textTertiary,
    );
    final SoundSelection? selection = _selection;
    final SoundWaveform? waveform = _source?.waveform;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: layout.pageGutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _kGap,
              children: <Widget>[
                Text(
                  widget.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.bodyMedium.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
                Text(l10n.soundboardTrimHelp, style: small),
                if (selection != null && waveform != null) ...<Widget>[
                  SoundTrimWaveform(
                    waveform: waveform,
                    selection: selection,
                    playhead: _playhead,
                    onChanged: _change,
                  ),
                  _buildRange(l10n, selection, small),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FluxerButton.secondary(
                      size: FluxerButtonSize.small,
                      fitContent: true,
                      label: _playback == null
                          ? l10n.soundboardTrimPlay
                          : l10n.uiPause,
                      icon: _playback == null
                          ? PhosphorIconsFill.play
                          : PhosphorIconsFill.pause,
                      onPressed: selection.isValid ? _togglePlayback : null,
                    ),
                  ),
                ] else if (_error == null)
                  const SizedBox(
                    height: _kLoadingHeight,
                    child: Center(child: FluxerLoadingSpinner()),
                  ),
                if (_error case final String error)
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      error,
                      style: small.copyWith(color: colors.statusDanger),
                    ),
                  ),
              ],
            ),
          ),
        ),
        FluxerSheetActions(
          actions: <Widget>[
            FluxerButton.secondary(
              label: l10n.cancel,
              fitContent: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
            FluxerButton.primary(
              label: l10n.soundboardTrimUse,
              fitContent: true,
              isLoading: _submitting,
              onPressed: (selection?.isValid ?? false) && !_submitting
                  ? () => unawaited(_confirm())
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRange(
    FluxerLocalizations l10n,
    SoundSelection selection,
    TextStyle style,
  ) {
    String seconds(Duration at) => soundSecondsLabel(l10n, at);
    final TextStyle figures = style.copyWith(
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 8,
      children: <Widget>[
        Text(
          l10n.soundboardTrimSelection(
            seconds(selection.length),
            seconds(kSoundMaxDuration),
          ),
          style: selection.isValid
              ? figures
              : figures.copyWith(color: context.colors.statusDanger),
        ),
        Text(
          l10n.soundboardTrimRange(
            seconds(selection.start),
            seconds(selection.end),
          ),
          style: figures,
        ),
      ],
    );
  }
}
