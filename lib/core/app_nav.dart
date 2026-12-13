import 'package:flutter/foundation.dart';

class AppNav {
  static final ValueNotifier<int> tabIndex = ValueNotifier<int>(0);
  static final ValueNotifier<String> category = ValueNotifier<String>('Tout');

  static void goToServices([String cat = 'Tout']) {
    category.value = cat;
    tabIndex.value = 1;
  }

  static void goToAppointments() => tabIndex.value = 2;
}