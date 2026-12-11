import 'package:material_ui/material_ui.dart';

import 'snow/snow_view.dart';

void main() {
  runApp(
    MaterialApp(
      home: Material(color: Colors.transparent, child: const SnowView()),
    ),
  );
}
