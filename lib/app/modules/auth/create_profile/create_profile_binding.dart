import 'package:get/get.dart';

import 'create_profile_controller.dart';

class CreteProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateProfileController>(() => CreateProfileController());
  }
}
