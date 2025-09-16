import 'package:flutter/material.dart';
import 'package:gate_01/app/modules/dashboard/views/home_view.dart';
import 'package:gate_01/app/modules/dashboard/views/liked_view.dart';
import 'package:get/get.dart';

class DashBoardController extends GetxController {
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  Widget viewsList({required int selectedIndex}) {
    switch (selectedIndex) {
      case 1:
        return HomeView();
      case 2:
        return LikedView();
      default:
        return HomeView();
    }
  }
}
