import 'package:Gate01/app/modules/auth/property_prefrence/property_preference_controller.dart';
import 'package:get/get.dart';

class PropertyPreferenceBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PropertyPreferenceController>(
      () => PropertyPreferenceController(),
    );
  }
}
