import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snow_overlay/config/snow_settings.dart';
import 'package:snow_overlay/snow/snow_painter.dart';

import 'snow_field.dart';

class SnowView extends StatefulWidget {
  const new({super.key});

  @override
  State<SnowView> createState() => _SnowViewState();
}

class _SnowViewState extends State<SnowView>
    with SingleTickerProviderStateMixin {
  SnowSettings snowSettings = SnowSettings(
    x: 1,
    y: 1,
    phase: 1,
    depth: 1,
    dtMultiplier: 1,
    count: 200,
  );

  late final _field = SnowField(
    settings: snowSettings,
  );
  late final Ticker _ticker;
  Duration _last = .zero;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ticker = createTicker(_onTick)..start();
    });
  }

  void _onTick(Duration elapsed) {
    final dt = (elapsed - _last).inMicroseconds / 1000000;
    _last = elapsed;
    final size = context.size;
    if (size == null || size.isEmpty) return;
    _field.update(min(dt, 0.05), size);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox.expand(child: CustomPaint(painter: SnowPainter(_field))),
        Align(
          alignment: .topLeft,
          child: SizedBox(
            width: 300,
            height: 300,
            child: ColoredBox(
              color: Colors.black45,
              child: Column(
                children: [
                  Slider(
                    value: snowSettings.dtMultiplier,
                    max: 10,
                    onChanged: (double value) {
                      setState(() {
                        snowSettings.dtMultiplier = value;
                      });
                    },
                  ),
                  Slider(
                    value: snowSettings.x,
                    max: 10,
                    onChanged: (double value) {
                      setState(() {
                        snowSettings.x = value;
                      });
                    },
                  ),
                  Slider(
                    value: snowSettings.y,
                    max: 10,
                    onChanged: (double value) {
                      setState(() {
                        snowSettings.y = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
