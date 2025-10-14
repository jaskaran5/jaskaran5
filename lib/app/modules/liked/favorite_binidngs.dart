import 'package:Gate01/app/modules/liked/favorite_controller.dart';
import 'package:get/get.dart';

class FavoriteBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}
