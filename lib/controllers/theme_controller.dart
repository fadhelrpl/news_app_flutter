import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  var isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }

  Color get searchBarBg =>
      isDarkMode.value ? Colors.grey[900]! : Colors.grey[200]!;

  Color get searchBarFg =>
      isDarkMode.value ? Colors.grey[400]! : Colors.grey[700]!;
}
