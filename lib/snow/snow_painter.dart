import 'package:flutter/widgets.dart';

import 'snow_field.dart';

class SnowPainter extends CustomPainter {
  SnowPainter(this.field) : super(repaint: field);

  final SnowField field;
  final _paint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    for (final flake in field.flakes) {
      _paint.color = Color.fromRGBO(255, 255, 255, flake.opacity);
      canvas.drawCircle(Offset(flake.drawX, flake.y), flake.radius, _paint);
    }
  }

  @override
  bool shouldRepaint(SnowPainter oldDelegate) =>
      oldDelegate.field != field;
}
