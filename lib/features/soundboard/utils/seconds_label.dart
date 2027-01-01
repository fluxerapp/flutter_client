import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:intl/intl.dart';

String soundSecondsLabel(FluxerLocalizations l10n, Duration length) =>
    l10n.soundboardTrimSeconds(
      NumberFormat(
        '0.00',
        l10n.localeName,
      ).format(length.inMicroseconds / Duration.microsecondsPerSecond),
    );
