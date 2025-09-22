import 'package:get/get.dart';

import 'api_helper.dart';
import 'api_helper_impl.dart';

class ApiBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiHelper>(ApiHelperImpl());
  }
}
