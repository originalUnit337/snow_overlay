import 'dart:math';

class SnowFlake {
  double x;
  double y;
  double phase;
  final double depth;

  new({
    required this.x,
    required this.y,
    required this.phase,
    required this.depth
  });

  double get radius => 1 * 3 * depth;
  double get speed => 30 + 70 * depth;
  double get opacity => 0.4 + 0.6 * depth;
  double get drawX => x + sin(phase) * 15;
}