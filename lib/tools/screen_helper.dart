
import 'package:flutter/cupertino.dart';


class ScreenHelper{

  ScreenHelper._();

  static late ScreenSafetyDistance screenSafety;

  static void setup(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    screenSafety = ScreenSafetyDistance(
      padding.top,
      padding.bottom,
      padding.left,
      padding.right,
    );
    print(screenSafety);
  }
}

class ScreenSafetyDistance{
  ScreenSafetyDistance(this.top, this.bottom, this.left, this.right);

  late final double top;
  late final double bottom;
  late final double left;
  late final double right;
}