import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';

ProviderContainer? openerContainer(BuildContext opener) {
  try {
    return ProviderScope.containerOf(opener, listen: false);
  } on Object {
    return null;
  }
}

Widget inOpenerScope(
  ProviderContainer? opener,
  BuildContext context,
  WidgetBuilder builder,
) {
  if (opener == null || identical(openerContainer(context), opener)) {
    return builder(context);
  }
  return UncontrolledProviderScope(
    container: opener,
    child: Builder(builder: builder),
  );
}

WidgetBuilder keepOpenerScope(BuildContext opener, WidgetBuilder builder) {
  final ProviderContainer? container = openerContainer(opener);
  if (container == null) {
    return builder;
  }
  return (BuildContext context) => inOpenerScope(container, context, builder);
}
