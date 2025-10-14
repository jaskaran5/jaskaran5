import 'package:Gate01/app/modules/property/property_detail_controller.dart';
import 'package:get/get.dart';

class PropertyDetailBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PropertyDetailController>(() => PropertyDetailController());
  }
}
