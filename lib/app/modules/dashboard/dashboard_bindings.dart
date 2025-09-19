import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:get/get.dart';

class DashBoardBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<DashBoardController>(DashBoardController());
  }
}
