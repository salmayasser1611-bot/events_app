import 'package:flutter/cupertino.dart';

class SizeConfig {
}
extension ScreenUtils on BuildContext{
  double get height=> MediaQuery.of(this).size.height;
  double get width =>MediaQuery.of(this).size.width;
}