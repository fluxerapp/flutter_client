import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_key_names.dart';
import 'package:fluxer_app/features/input/domain/mouse_button_tracker.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class KeybindRecorder extends StatefulWidget {
  const KeybindRecorder({
    required this.combo,
    required this.onChanged,
    this.enabled = true,
    this.semanticLabel,
    super.key,
  });

  final StoredKeybindCombo combo;
  final ValueChanged<StoredKeybindCombo> onChanged;
  final bool enabled;
  final String? semanticLabel;

  static int _activeRecorders = 0;

  static bool get isRecording => _activeRecorders > 0;

  @override
  State<KeybindRecorder> createState() => _KeybindRecorderState();
}

class _KeybindRecorderState extends State<KeybindRecorder> {
  final FocusNode _focusNode = FocusNode(debugLabel: 'KeybindRecorder');
  bool _recording = false;
  final MouseButtonTracker _mouseButtons = MouseButtonTracker();
  final Set<PhysicalKeyboardKey> _heldModifiers = <PhysicalKeyboardKey>{};
  final Set<String> _seenModifierCodes = <String>{};
  StoredKeybindCombo? _lastModifierCombo;
  StoredKeybindCombo? _preview;
  bool _sawNonModifier = false;

  static const List<(String, String)> _kModifierSidePairs = <(String, String)>[
    ('ShiftLeft', 'ShiftRight'),
    ('ControlLeft', 'ControlRight'),
    ('AltLeft', 'AltRight'),
    ('MetaLeft', 'MetaRight'),
  ];

  void _resetCapture() {
    _heldModifiers.clear();
    _seenModifierCodes.clear();
    _lastModifierCombo = null;
    _preview = null;
    _sawNonModifier = false;
  }

  @override
  void dispose() {
    if (_recording) {
      KeybindRecorder._activeRecorders--;
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointerEvent);
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _startRecording() {
    if (!widget.enabled || _recording) {
      return;
    }
    KeybindRecorder._activeRecorders++;
    _mouseButtons.reset();
    _resetCapture();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointerEvent);
    setState(() => _recording = true);
    _focusNode.requestFocus();
    announceForScreenReader(
      context,
      FluxerLocalizations.of(context).keybindRecorderRecording,
    );
  }

  void _stopRecording() {
    if (!_recording) {
      return;
    }
    KeybindRecorder._activeRecorders--;
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointerEvent);
    setState(() {
      _recording = false;
      _resetCapture();
    });
    _focusNode.unfocus();
  }

  void _onPointerEvent(PointerEvent event) {
    final int? button = _mouseButtons
        .track(event)
        ?.pressed
        .where(kRecordableMouseButtons.contains)
        .firstOrNull;
    if (button == null) {
      return;
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    widget.onChanged(
      widget.combo.withTrigger(
        KeybindCombo(
          key: '',
          mouseButton: button,
          ctrl: keyboard.isControlPressed,
          alt: keyboard.isAltPressed,
          shift: keyboard.isShiftPressed,
          meta: keyboard.isMetaPressed,
        ),
      ),
    );
    _stopRecording();
  }

  StoredKeybindCombo _modifierCombo(KeyEvent event) {
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    return StoredKeybindCombo(
      key: webKeyForKeyEvent(event),
      code: webCodeForPhysicalKey(event.physicalKey),
      ctrl: keyboard.isControlPressed,
      alt: keyboard.isAltPressed,
      shift: keyboard.isShiftPressed,
      meta: keyboard.isMetaPressed,
      modifierOnly: true,
      global: widget.combo.global,
      enabled: widget.combo.enabled,
    );
  }

  void _commitModifierOnly(StoredKeybindCombo combo) {
    final int flags = <bool>[
      combo.ctrl,
      combo.alt,
      combo.shift,
      combo.meta,
    ].where((bool flag) => flag).length;
    bool bothSides = false;
    String? code = combo.code;
    if (flags == 1) {
      for (final (String left, String right) in _kModifierSidePairs) {
        if (_seenModifierCodes.contains(left) &&
            _seenModifierCodes.contains(right)) {
          bothSides = true;
          code = left;
        }
      }
    }
    widget.onChanged(combo.copyWith(code: code, bothSides: bothSides));
    _stopRecording();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (!_recording) {
      return KeyEventResult.ignored;
    }
    if (event is KeyRepeatEvent) {
      return KeyEventResult.handled;
    }
    if (event is KeyUpEvent) {
      if (!isModifierKeyEvent(event) ||
          event.logicalKey == LogicalKeyboardKey.fn ||
          _sawNonModifier) {
        return KeyEventResult.handled;
      }
      _heldModifiers.remove(event.physicalKey);
      final StoredKeybindCombo? combo = _lastModifierCombo;
      if (_heldModifiers.isEmpty && combo != null) {
        _commitModifierOnly(combo);
      }
      return KeyEventResult.handled;
    }
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    final bool noModifiers =
        !keyboard.isControlPressed &&
        !keyboard.isAltPressed &&
        !keyboard.isMetaPressed &&
        !keyboard.isShiftPressed;
    if (event.logicalKey == LogicalKeyboardKey.escape && noModifiers) {
      _stopRecording();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.fn) {
      return KeyEventResult.handled;
    }
    if (isModifierKeyEvent(event)) {
      _heldModifiers.add(event.physicalKey);
      final String? code = webCodeForPhysicalKey(event.physicalKey);
      if (code != null) {
        _seenModifierCodes.add(code);
      }
      final StoredKeybindCombo combo = _modifierCombo(event);
      setState(() {
        _lastModifierCombo = combo;
        _preview = combo;
      });
      return KeyEventResult.handled;
    }
    final KeybindCombo? combo = keybindComboFromKeyEvent(event);
    if (combo == null) {
      return KeyEventResult.handled;
    }
    _sawNonModifier = true;
    widget.onChanged(widget.combo.withTrigger(combo));
    _stopRecording();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final List<String> chips = widget.combo.hasTriggerInput
        ? formatCustomKeybindChips(l10n, widget.combo.toKeybindCombo())
        : const <String>[];
    final StoredKeybindCombo? preview = _preview;
    final List<String> previewChips = preview == null
        ? const <String>[]
        : formatCustomKeybindChips(l10n, preview.toKeybindCombo());
    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _onKeyEvent,
      onFocusChange: (bool focused) {
        if (!focused) {
          _stopRecording();
        }
      },
      child: Semantics(
        button: true,
        enabled: widget.enabled,
        toggled: _recording,
        label: widget.semanticLabel ?? l10n.keybindRecorderSemanticLabel,
        value: _recording
            ? (previewChips.isNotEmpty
                  ? previewChips.join(' ')
                  : l10n.keybindRecorderRecording)
            : chips.isEmpty
            ? l10n.keybindRecorderUnassigned
            : chips.join(' '),
        onTap: widget.enabled
            ? (_recording ? _stopRecording : _startRecording)
            : null,
        excludeSemantics: true,
        child: FluxerGestureDetector(
          excludeFromSemantics: true,
          onTap: _recording ? _stopRecording : _startRecording,
          child: AnimatedContainer(
            duration: context.motion.fast,
            constraints: const BoxConstraints(minHeight: 36, minWidth: 140),
            padding: EdgeInsets.symmetric(
              horizontal: layout.s3,
              vertical: layout.s2,
            ),
            decoration: BoxDecoration(
              color: colors.backgroundTertiary,
              borderRadius: layout.radiusMd,
              border: Border.all(
                color: _recording ? colors.brandPrimary : colors.borderColor,
                width: _recording ? 2 : 1,
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              widthFactor: 1,
              child: _recording && previewChips.isNotEmpty
                  ? FluxerKeybindHint(keys: previewChips)
                  : _recording
                  ? Text(
                      l10n.keybindRecorderRecording,
                      style: context.textStyles.label.copyWith(
                        color: colors.textSecondary,
                      ),
                    )
                  : chips.isEmpty
                  ? Text(
                      l10n.keybindRecorderUnassigned,
                      style: context.textStyles.label.copyWith(
                        color: colors.textTertiary,
                      ),
                    )
                  : FluxerKeybindHint(keys: chips),
            ),
          ),
        ),
      ),
    );
  }
}
