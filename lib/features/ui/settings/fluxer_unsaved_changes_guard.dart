import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_unsaved_changes_controller.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_unsaved_changes_scope.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerUnsavedChangesGuard extends StatefulWidget {
  const FluxerUnsavedChangesGuard({
    required this.controller,
    required this.showsHeaderBanner,
    required this.child,
    super.key,
  });

  final FluxerUnsavedChangesController controller;
  final bool showsHeaderBanner;
  final Widget child;

  @override
  State<FluxerUnsavedChangesGuard> createState() =>
      _FluxerUnsavedChangesGuardState();
}

class _FluxerUnsavedChangesGuardState extends State<FluxerUnsavedChangesGuard> {
  bool _wasFlashing = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(FluxerUnsavedChangesGuard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      widget.controller.addListener(_onControllerChanged);
      _wasFlashing = widget.controller.flashing;
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  void _onControllerChanged() {
    final bool flashing = widget.controller.flashing;
    if (flashing && !_wasFlashing && mounted) {
      final FluxerLocalizations? l10n = Localizations.of<FluxerLocalizations>(
        context,
        FluxerLocalizations,
      );
      final String? label =
          widget.controller.dirtyEntry?.label ?? l10n?.uiUnsavedChangesCareful;
      if (label != null) {
        announceForScreenReader(context, label);
      }
    }
    _wasFlashing = flashing;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerUnsavedChangesController controller = widget.controller;
    return FluxerUnsavedChangesScope(
      controller: controller,
      showsHeaderBanner: widget.showsHeaderBanner,
      child: ListenableBuilder(
        listenable: controller,
        child: widget.child,
        builder: (BuildContext context, Widget? child) => PopScope<Object?>(
          canPop: !controller.isDirty,
          onPopInvokedWithResult: (bool didPop, Object? result) {
            if (!didPop) {
              controller.flash();
            }
          },
          child: child!,
        ),
      ),
    );
  }
}
