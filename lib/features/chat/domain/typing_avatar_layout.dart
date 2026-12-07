import 'package:fluxer_app/shared/utils/guild_user_display.dart';

typedef TypingUserEntry = ({String userId, GuildUserDisplay display});

class TypingAvatarLayout {
  const TypingAvatarLayout._({required this.users, required this.visibleCount});

  factory TypingAvatarLayout.of(List<TypingUserEntry> users) {
    return TypingAvatarLayout._(
      users: users,
      visibleCount: visibleCountFor(users.length),
    );
  }

  static int visibleCountFor(int total) =>
      total > kMaxVisible ? kMaxVisible - 1 : total;

  static const int kMaxVisible = 3;
  static const int kOverflowCap = 99;

  final List<TypingUserEntry> users;
  final int visibleCount;

  int get hiddenCount => users.length - visibleCount;

  bool get showsOverflow => hiddenCount > 0;

  bool sameShapeAsTotal(int total) =>
      visibleCount == visibleCountFor(total) &&
      showsOverflow == total > visibleCountFor(total);
}
