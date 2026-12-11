import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snow_overlay/config/snow_settings.dart';
import 'package:snow_overlay/snow/snow_painter.dart';
import 'package:tray_manager/tray_manager.dart';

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

  static const _regionChannel = MethodChannel('snow/region');
  Future<void> _setRegion(Rect rect) {
    return _regionChannel.invokeMethod('setRegion', {
      'x': rect.left,
      'y': rect.top,
      'width': rect.width,
      'height': rect.height,
    });
  }

  late final _field = SnowField(settings: snowSettings);
  late final Ticker _ticker;
  Duration _last = .zero;

  late final TrayIcon _trayIcon;
  late final Menu _menu;

  bool show = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ticker = createTicker(_onTick)..start();
    });

    _trayIcon = TrayIcon.create()!;
    _trayIcon.icon = ImageAsset.fromAsset('assets/icon_flutter.png');
    _menu = Menu.create()!;
    final exitAppItem = MenuItem.createWithLabelAndType('Exit', .normal)!;
    exitAppItem.addListener((event) {
      ServicesBinding.instance.exitApplication(.cancelable);
    });
    final showAppItem = MenuItem.createWithLabelAndType(
      'Show settings',
      .checkbox,
    )!;
    showAppItem.addListener((event) async {
      setState(() {
        show = !show;
      });
      showAppItem.state = showAppItem.state == .checked
          ? MenuItemState.unchecked
          : MenuItemState.checked;
      await _setRegion(Rect.fromLTWH(0, 0, 300, 300));
    });
    _menu.addItem(showAppItem);
    _menu.addItem(exitAppItem);
    _trayIcon.setContextMenu(_menu);
    _trayIcon.setContextMenuTrigger(.rightClicked);
    _trayIcon.setVisible(true);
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
    _menu.dispose();
    _trayIcon.dispose();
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
            child: show
                ? ColoredBox(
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
                  )
                : SizedBox(),
          ),
        ),
      ],
    );
  }
}
