import 'dart:ui';

enum TabGroupColor {
  grey(Color(0xFF8C9099)),
  blue(Color(0xFF6B8FD6)),
  teal(Color(0xFF4EA3A3)),
  green(Color(0xFF6BA370)),
  yellow(Color(0xFFC2A04C)),
  orange(Color(0xFFCC8A57)),
  red(Color(0xFFC96F6F)),
  pink(Color(0xFFC674A5)),
  purple(Color(0xFF937CCF));

  const TabGroupColor(this.color);

  final Color color;
}

class TabGroup {
  const TabGroup({
    required this.id,
    required this.color,
    this.name = '',
    this.collapsed = false,
  });

  static const int kMaxNameLength = 50;

  final String id;
  final String name;
  final TabGroupColor color;
  final bool collapsed;

  TabGroup copyWith({String? name, TabGroupColor? color, bool? collapsed}) =>
      TabGroup(
        id: id,
        name: name ?? this.name,
        color: color ?? this.color,
        collapsed: collapsed ?? this.collapsed,
      );

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'name': name,
    'color': color.name,
    'collapsed': collapsed,
  };

  static TabGroup? tryFromJson(Object? json) {
    if (json is! Map) {
      return null;
    }
    final Object? id = json['id'];
    if (id is! String) {
      return null;
    }
    final Object? name = json['name'];
    return TabGroup(
      id: id,
      name: name is String ? name : '',
      color:
          TabGroupColor.values.asNameMap()[json['color']] ?? TabGroupColor.grey,
      collapsed: json['collapsed'] == true,
    );
  }
}
