import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
  ThemeMode appTheme=ThemeMode.dark;
  bool isDark()=>appTheme==ThemeMode.dark;
  void changeTheme (ThemeMode newTheme){
    if(newTheme==appTheme)
      return;
    appTheme=ThemeMode.light;
    notifyListeners();
  }
}