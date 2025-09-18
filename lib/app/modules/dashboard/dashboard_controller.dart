import 'package:flutter/material.dart';
import 'package:gate_01/app/modules/map/google_map_view.dart';
import 'package:gate_01/app/modules/home/home_view.dart';
import 'package:gate_01/app/modules/liked/liked_view.dart';
import 'package:gate_01/app/modules/settings/settings_view.dart';
import 'package:get/get.dart';

class DashBoardController extends GetxController {
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    printInfo(info: 'Selected Tab $index');
    selectedIndex.value = index;
  }

  Widget viewsList({required int selectedIndex}) {
    switch (selectedIndex) {
      case 0:
        return HomeView();
      case 1:
        return GoogleMapView();
      case 2:
        return LikedView();
      case 3:
        return SettingsView();

      default:
        return HomeView();
    }
  }
}
