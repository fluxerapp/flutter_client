import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/text/fluxer_elapsed_builder.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clock_duration.dart';

class LocationTabCallTimer extends StatelessWidget {
  const LocationTabCallTimer({required this.since, super.key});

  final DateTime since;

  @override
  Widget build(BuildContext context) {
    final Color color = Color.lerp(
      context.colors.textSecondary,
      context.colors.statusOnline,
      0.65,
    )!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: <Widget>[
        PhosphorIcon(PhosphorIconsFill.speakerHigh, size: 12, color: color),
        Flexible(
          child: FluxerElapsedBuilder(
            since: since,
            builder: (BuildContext context, Duration elapsed) => Text(
              formatClockDuration(elapsed),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.clip,
              textDirection: TextDirection.ltr,
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                color: color,
                fontSize: 12,
                height: 16 / 12,
                fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
