import 'dart:math' as math;

import 'package:fluxer_app/material_ui.dart';

class PremiumStoreGrid extends StatelessWidget {
  const PremiumStoreGrid({
    required this.columns,
    required this.children,
    this.gap = 16,
    super.key,
  });

  final int columns;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final int count = math.max(1, columns);
    final List<Widget> rows = [];
    for (int start = 0; start < children.length; start += count) {
      if (rows.isNotEmpty) {
        rows.add(SizedBox(height: gap));
      }
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < count; i++) ...[
                if (i > 0) SizedBox(width: gap),
                Expanded(
                  child: start + i < children.length
                      ? children[start + i]
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}
