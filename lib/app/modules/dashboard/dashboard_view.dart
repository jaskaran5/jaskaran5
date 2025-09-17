import 'package:flutter/material.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';
import 'package:gate_01/app/modules/dashboard/bottom_nav_bar_view.dart';
import 'package:gate_01/app/modules/dashboard/dashboard_controller.dart';
import 'package:get/get.dart';

class DashboardView extends GetView<DashBoardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            controller.viewsList(selectedIndex: controller.selectedIndex.value),
            Padding(
              padding: Dimens.edgeInsets0.copyWith(
                bottom: MediaQuery.of(context).viewPadding.bottom,
              ),
              child: BottomNavBarView(
                controller.selectedIndex.value,
                controller.changeTabIndex,
              ),
            ),
          ],
        );
      }),
    );
  }
}
