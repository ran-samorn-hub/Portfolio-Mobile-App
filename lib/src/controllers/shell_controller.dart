import 'package:flutter/material.dart' show ThemeMode;
import 'package:get/get.dart';

class ShellController extends GetxController {
  final RxInt tabIndex = 0.obs;
  final Rx<ThemeMode> themeMode = ThemeMode.system.obs;

  void selectTab(int index) => tabIndex.value = index;

  void toggleTheme() {
    themeMode.value =
        themeMode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}
