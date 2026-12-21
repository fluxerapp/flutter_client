import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/group_color_picker.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class TabGroupEditor extends ConsumerStatefulWidget {
  const TabGroupEditor({
    required this.draft,
    required this.onSubmit,
    super.key,
  });

  final ValueNotifier<TabGroup> draft;
  final VoidCallback onSubmit;

  static Future<void> show(
    BuildContext context,
    WidgetRef ref,
    String groupId,
  ) async {
    final TabGroup? group = ref.read(locationTabsProvider).groupWithId(groupId);
    if (group == null) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ValueNotifier<TabGroup> draft = ValueNotifier<TabGroup>(group);
    final bool? saved = await FluxerModal.show<bool>(
      context,
      title: l10n.tabsGroupEdit,
      centered: true,
      builder: (BuildContext context, _) => TabGroupEditor(
        draft: draft,
        onSubmit: () => Navigator.of(context).pop(true),
      ),
      actionsBuilder: (void Function([bool?]) pop) => <Widget>[
        FluxerButton.primary(label: l10n.save, onPressed: () => pop(true)),
        const SizedBox(height: 8),
        FluxerButton.secondary(label: l10n.cancel, onPressed: pop),
      ],
    );
    if (saved ?? false) {
      ref
          .read(locationTabsProvider.notifier)
          .editGroup(groupId, name: draft.value.name, color: draft.value.color);
    }
  }

  @override
  ConsumerState<TabGroupEditor> createState() => _TabGroupEditorState();
}

class _TabGroupEditorState extends ConsumerState<TabGroupEditor> {
  late final TextEditingController _name = TextEditingController(
    text: widget.draft.value.name,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16,
    children: <Widget>[
      FluxerInput(
        controller: _name,
        label: FluxerLocalizations.of(context).tabsGroupName,
        maxLength: TabGroup.kMaxNameLength,
        autofocus: true,
        onChanged: (String name) =>
            widget.draft.value = widget.draft.value.copyWith(name: name),
        onSubmitted: (_) => widget.onSubmit(),
      ),
      ValueListenableBuilder<TabGroup>(
        valueListenable: widget.draft,
        builder: (_, TabGroup draft, _) => TabGroupColorPicker(
          value: draft.color,
          onChanged: (TabGroupColor color) =>
              widget.draft.value = draft.copyWith(color: color),
        ),
      ),
    ],
  );
}
