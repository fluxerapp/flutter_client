import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchSkeleton extends StatelessWidget {
  const ChannelSearchSkeleton({super.key});

  static const int _kRows = 6;
  static const double _kAvatarSize = 40;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final Color tile = context.colors.backgroundModifierHover;
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: tile, borderRadius: layout.radiusSm),
    );
    return ListView.builder(
      key: const ValueKey<String>('search-skeleton'),
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(layout.s4, layout.s3, layout.s4, 0),
      itemCount: _kRows,
      itemBuilder: (BuildContext context, int index) => Padding(
        padding: EdgeInsets.only(bottom: layout.s5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: _kAvatarSize,
              height: _kAvatarSize,
              decoration: BoxDecoration(color: tile, shape: BoxShape.circle),
            ),
            SizedBox(width: layout.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  bar(96 + (index % 3) * 24, 12),
                  SizedBox(height: layout.s2),
                  bar(double.infinity, 10),
                  SizedBox(height: layout.s1_5),
                  bar(140 + (index % 2) * 60, 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
