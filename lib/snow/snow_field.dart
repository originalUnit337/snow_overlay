import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:snow_overlay/snow/snow_flake.dart';

import '../config/snow_settings.dart';

class SnowField extends ChangeNotifier {
  int count = 200;
  double wind = 20.0;

  SnowSettings settings;

  SnowField({required this.settings});

  final _random = Random();
  final flakes = <SnowFlake>[];
  Size _size = Size.zero;

  void update(double dt, Size size) {
    dt *= settings.dtMultiplier;
    if (size != _size) {
      _size = size;
      flakes..clear()..addAll(List.generate(settings.count, (_) => _createFlake()));
    }
    // wind = _random.nextDouble() * 40 -20;
    for (final flake in flakes) {
      flake.y += flake.speed * dt * settings.y;
      flake.x = (flake.x + wind * flake.depth * dt * settings.x) % size.width;
      flake.phase += dt * settings.dtMultiplier;

      if (flake.y > size.height) {
        flake.y = -flake.radius;
        flake.x = _random.nextDouble() * size.width;
      }
    }
    notifyListeners();
  }

  SnowFlake _createFlake() => SnowFlake(
    x: _random.nextDouble() * _size.width * settings.x,
    y: _random.nextDouble() * _size.height * settings.y,
    depth: _random.nextDouble() * settings.depth,
    phase: _random.nextDouble() * 2 * pi * settings.phase,
  );
}