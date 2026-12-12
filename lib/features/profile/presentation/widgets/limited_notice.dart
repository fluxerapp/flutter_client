import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileLimitedNotice extends StatelessWidget {
  const UserProfileLimitedNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return FluxerWarningAlert(
      message: FluxerLocalizations.of(context).userProfileLimitedNotice,
    );
  }
}
