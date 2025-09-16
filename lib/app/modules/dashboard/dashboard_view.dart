import 'package:flutter/material.dart';
import 'package:gate_01/app/modules/dashboard/bottom_nav_bar_view.dart';
import 'package:gate_01/app/modules/dashboard/dashboard_controller.dart';
import 'package:get/get.dart';

class DashboardView extends GetView<DashBoardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Obx(
        () => BottomNavBarView(
          controller.selectedIndex.value,
          controller.changeTabIndex,
        ),
      ),
      body: Obx(() {
        return controller.viewsList(
          selectedIndex: controller.selectedIndex.value,
        );
      }),
    );
  }
}
