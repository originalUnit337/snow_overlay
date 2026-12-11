import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

import 'snow/snow_view.dart';

void main() {
  // runApp(const MainApp());\
  runApp(
    MaterialApp(
      home: Material(color: Colors.transparent, child: const SnowView()),
    ),
  );

  // WidgetsBinding.instance.addPostFrameCallback((_) async {
  //   await Future.delayed(const Duration(milliseconds: 500));
  //   final window = WindowManager.instance.getCurrent();
  //   if (window == null) {
  //     debugPrint('No window found!');
  //     return;
  //   }
  //   window.setFrameless(true);
  //   window.hasShadow = false;
  //   window.backgroundColor = const Color(0x00000000).toNative();
  //   // window.maximize();
  //   window.isAlwaysOnTop = true;
  //   // window.setIgnoreMouseEvents(true, false);
  //   window.show();
  // });
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return const MaterialApp(
    //   home: Scaffold(body: Center(child: Text('Hello World!'))),
    // );
    return Center(
      child: SizedBox.square(
        dimension: 100,
        child: DecoratedBox(
          decoration: BoxDecoration(color: Color(0xFFFFFFFF), shape: .circle),
        ),
      ),
    );
  }
}
