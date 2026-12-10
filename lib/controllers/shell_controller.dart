import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ShellController extends GetxController {
  final selectedTab = 0.obs;
  final isSearchFocused = false.obs;

  void selectTab(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    isSearchFocused.value = false;
    selectedTab.value = index;
  }

  void setSearchFocused(bool focused) {
    isSearchFocused.value = focused;
  }
}
