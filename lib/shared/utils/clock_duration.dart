String formatClockDuration(Duration duration) {
  final Duration shown = duration.isNegative ? Duration.zero : duration;
  String pad(int value) => value.toString().padLeft(2, '0');
  final String seconds = pad(shown.inSeconds % 60);
  final int minutes = shown.inMinutes % 60;
  return shown.inHours > 0
      ? '${shown.inHours}:${pad(minutes)}:$seconds'
      : '$minutes:$seconds';
}
