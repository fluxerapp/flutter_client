import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/content.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/mark_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showVerifyEncryption(
  BuildContext context, {
  required PersonPrivacy person,
  required String displayName,
}) {
  final String title = FluxerLocalizations.of(context).voiceVerifyEncryption;
  final ValueNotifier<bool> hasFailed = ValueNotifier<bool>(false);
  final Widget content = VerifyEncryptionContent(
    userId: person.userId,
    connectionId: person.connectionId,
    displayName: displayName,
    hasFailed: hasFailed,
  );
  final Widget button = VerifyEncryptionMarkButton(
    userId: person.userId,
    connectionId: person.connectionId,
    hasFailed: hasFailed,
  );
  if (usesDesktopPointerUi(context)) {
    return FluxerModal.show<void>(
      context,
      useRootNavigator: true,
      title: title,
      builder: (_, _) => content,
      actions: <Widget>[button],
    );
  }
  return FluxerBottomSheet.show<void>(
    context,
    useRootNavigator: true,
    title: title,
    builder: (BuildContext sheetContext, _) => SingleChildScrollView(
      padding: settingsSheetScrollPadding(sheetContext),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: sheetContext.layout.s4,
        children: <Widget>[content, button],
      ),
    ),
  );
}
