import 'package:fluxer_app/material_ui.dart';

class PremiumStorePanelLinks extends StatelessWidget {
  const PremiumStorePanelLinks({required this.links, super.key});

  final List<Widget> links;

  @override
  Widget build(BuildContext context) {
    return Wrap(alignment: WrapAlignment.center, spacing: 24, children: links);
  }
}
