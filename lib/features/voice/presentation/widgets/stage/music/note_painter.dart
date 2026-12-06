import 'package:fluxer_app/material_ui.dart';

class VoiceStageMusicNotePainter extends CustomPainter {
  const VoiceStageMusicNotePainter({required this.color, required this.muted});

  final Color color;
  final bool muted;

  static const double _kViewBox = 256;
  static const Offset _kSlashStart = Offset(40, 32);
  static const Offset _kSlashEnd = Offset(216, 224);
  static const double _kGapWidth = 48;
  static const double _kSlashWidth = 20;
  static const Radius _kSmallArc = Radius.circular(8);
  static const Radius _kHeadArc = Radius.circular(48);

  static Path _note() => Path()
    ..moveTo(210.3, 56.34)
    ..relativeLineTo(-80, -24)
    ..arcToPoint(const Offset(120, 40), radius: _kSmallArc, clockwise: false)
    ..lineTo(120, 148.26)
    ..arcToPoint(
      const Offset(136, 184),
      radius: _kHeadArc,
      largeArc: true,
      clockwise: false,
    )
    ..lineTo(136, 98.75)
    ..relativeLineTo(69.7, 20.91)
    ..arcToPoint(const Offset(216, 112), radius: _kSmallArc, clockwise: false)
    ..lineTo(216, 64)
    ..arcToPoint(
      const Offset(210.3, 56.34),
      radius: _kSmallArc,
      clockwise: false,
    )
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.shortestSide / _kViewBox;
    canvas
      ..save()
      ..translate(
        (size.width - _kViewBox * scale) / 2,
        (size.height - _kViewBox * scale) / 2,
      )
      ..scale(scale);
    final Paint fill = Paint()
      ..color = color
      ..isAntiAlias = true;
    if (!muted) {
      canvas
        ..drawPath(_note(), fill)
        ..restore();
      return;
    }
    canvas
      ..saveLayer(const Rect.fromLTWH(0, 0, _kViewBox, _kViewBox), Paint())
      ..drawPath(_note(), fill)
      ..drawLine(
        _kSlashStart,
        _kSlashEnd,
        Paint()
          ..blendMode = BlendMode.clear
          ..strokeWidth = _kGapWidth
          ..strokeCap = StrokeCap.round,
      )
      ..restore()
      ..drawLine(
        _kSlashStart,
        _kSlashEnd,
        Paint()
          ..color = color
          ..strokeWidth = _kSlashWidth
          ..strokeCap = StrokeCap.round,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(VoiceStageMusicNotePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.muted != muted;
}
