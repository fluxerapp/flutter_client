import 'package:flutter/foundation.dart';

import 'package:fluxer_app/material_ui.dart';

class SearchHighlightScope extends InheritedWidget {
  const SearchHighlightScope({
    required this.terms,
    required super.child,
    super.key,
  });

  static const Color _kBackgroundColor = Color(0x40FFE600);

  final List<String> terms;

  Color get backgroundColor => _kBackgroundColor;

  static SearchHighlightScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SearchHighlightScope>();

  @override
  bool updateShouldNotify(SearchHighlightScope oldWidget) =>
      !listEquals(terms, oldWidget.terms);
}
