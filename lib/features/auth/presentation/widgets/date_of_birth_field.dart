import 'package:cupertino_ui/cupertino_ui.dart'
    show
        CupertinoButton,
        CupertinoDatePicker,
        CupertinoDatePickerMode,
        showCupertinoModalPopup;
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/form_error_text.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart';

typedef DateOfBirthChanged = void Function(int? year, int? month, int? day);

String? formatDateOfBirth(int? year, int? month, int? day) {
  if (year == null || month == null || day == null) {
    return null;
  }
  final String y = year.toString().padLeft(4, '0');
  final String m = month.toString().padLeft(2, '0');
  final String d = day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

class DateOfBirthField extends StatelessWidget {
  const DateOfBirthField({
    required this.year,
    required this.month,
    required this.day,
    required this.onChanged,
    this.errorText,
    super.key,
  });

  final int? year;
  final int? month;
  final int? day;
  final DateOfBirthChanged onChanged;
  final String? errorText;

  int _daysInMonth(int? year, int? month) {
    if (year != null && month != null) {
      return DateTime(year, month + 1, 0).day;
    }
    return 31;
  }

  void _changeMonthOrYear(int? nextYear, int? nextMonth) {
    final int? nextDay = day != null && day! > _daysInMonth(nextYear, nextMonth)
        ? null
        : day;
    onChanged(nextYear, nextMonth, nextDay);
  }

  DateTime? get _selected => (year != null && month != null && day != null)
      ? DateTime(year!, month!, day!)
      : null;

  void _setDate(DateTime value) =>
      onChanged(value.year, value.month, value.day);

  Future<void> _pick(BuildContext context) async {
    final DateTime now = DateTime.now();
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      await _pickCupertino(context, now);
      return;
    }
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selected ?? now,
      firstDate: DateTime(now.year - 150),
      lastDate: now,
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null) {
      _setDate(picked);
    }
  }

  Future<void> _pickCupertino(BuildContext context, DateTime now) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    DateTime? chosen;
    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return Container(
          height: 300,
          color: sheetContext.colors.backgroundSecondary,
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: CupertinoButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: Text(l10n.registerDateOfBirthDone),
                  ),
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: _selected ?? now,
                    minimumDate: DateTime(now.year - 150),
                    maximumDate: now,
                    onDateTimeChanged: (DateTime value) => chosen = value,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    final DateTime? picked = chosen;
    if (picked != null && context.mounted) {
      _setDate(picked);
    }
  }

  static List<String> _fieldOrder(String locale) {
    final String pattern = DateFormat.yMd(locale).pattern ?? 'M/d/y';
    final List<String> order = <String>[];
    for (final int char in pattern.codeUnits) {
      final String c = String.fromCharCode(char);
      if ((c == 'M' || c == 'L') && !order.contains('month')) {
        order.add('month');
      } else if (c == 'd' && !order.contains('day')) {
        order.add('day');
      } else if (c == 'y' && !order.contains('year')) {
        order.add('year');
      }
    }
    if (order.length < 3) {
      return <String>['month', 'day', 'year'];
    }
    return order;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final String locale = Localizations.localeOf(context).toString();
    final DateTime? selected = _selected;
    final String formatted = selected == null
        ? ''
        : DateFormat.yMMMMd(locale).format(selected);
    final String? error = errorText;
    final Color placeholderColor =
        Theme.of(context).inputDecorationTheme.hintStyle?.color ??
        colors.textTertiary;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.registerDateOfBirth,
          style: textStyles.label.copyWith(color: colors.textPrimary),
        ),
        SizedBox(height: layout.s2),
        if (isMobileLayout(context))
          Semantics(
            button: true,
            label: l10n.registerDateOfBirth,
            value: <String?>[
              if (formatted.isNotEmpty)
                formatted
              else
                l10n.registerDateOfBirthNotSet,
              error,
            ].whereType<String>().join(', '),
            excludeSemantics: true,
            onTap: () => _pick(context),
            child: FluxerGestureDetector(
              onTap: () => _pick(context),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 44),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: colors.backgroundTertiary,
                  borderRadius: layout.radiusMd,
                  border: Border.all(
                    color: error != null
                        ? colors.statusDanger
                        : colors.backgroundModifierAccent,
                  ),
                ),
                child: Text(
                  formatted.isNotEmpty
                      ? formatted
                      : DateFormat.yMd(locale)
                            .format(DateTime(2000, 12, 30))
                            .replaceAll('2000', 'yyyy')
                            .replaceAll('30', 'dd')
                            .replaceAll('12', 'mm'),
                  style: textStyles.bodySmall.copyWith(
                    color: formatted.isNotEmpty
                        ? colors.textPrimary
                        : placeholderColor,
                  ),
                ),
              ),
            ),
          )
        else
          Builder(
            builder: (BuildContext context) {
              final Map<String, Widget> fields = <String, Widget>{
                'month': Expanded(
                  flex: 4,
                  child: FluxerSelect<int>(
                    hint: l10n.registerMonth,
                    semanticLabel:
                        '${l10n.registerDateOfBirth}, ${l10n.registerMonth}',
                    value: month,
                    onChanged: (int? v) => _changeMonthOrYear(year, v),
                    items: List.generate(
                      12,
                      (i) => FluxerSelectItem(
                        value: i + 1,
                        label: DateFormat.MMMM(
                          locale,
                        ).format(DateTime(2000, i + 1)),
                      ),
                    ),
                  ),
                ),
                'day': Expanded(
                  flex: 3,
                  child: FluxerSelect<int>(
                    hint: l10n.registerDay,
                    semanticLabel:
                        '${l10n.registerDateOfBirth}, ${l10n.registerDay}',
                    value: day,
                    onChanged: (int? v) => onChanged(year, month, v),
                    items: List.generate(
                      _daysInMonth(year, month),
                      (i) => FluxerSelectItem(value: i + 1, label: '${i + 1}'),
                    ),
                  ),
                ),
                'year': Expanded(
                  flex: 3,
                  child: FluxerSelect<int>(
                    hint: l10n.registerYear,
                    semanticLabel:
                        '${l10n.registerDateOfBirth}, ${l10n.registerYear}',
                    value: year,
                    onChanged: (int? v) => _changeMonthOrYear(v, month),
                    items: List.generate(150, (i) {
                      final int y = DateTime.now().year - i;
                      return FluxerSelectItem(value: y, label: '$y');
                    }),
                  ),
                ),
              };
              final List<String> order = _fieldOrder(locale);
              return Row(
                children: [
                  for (var i = 0; i < order.length; i++) ...[
                    if (i > 0) SizedBox(width: layout.s2),
                    fields[order[i]]!,
                  ],
                ],
              );
            },
          ),
        if (error != null) ...[
          SizedBox(height: layout.s1),
          AuthFormErrorText(error, liveRegion: false),
        ],
      ],
    );
  }
}
