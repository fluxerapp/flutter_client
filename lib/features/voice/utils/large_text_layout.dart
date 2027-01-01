import 'package:fluxer_app/material_ui.dart';

const double _kLargeTextScale = 1.5;

bool usesLargeTextLayout(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(1) >= _kLargeTextScale;
