import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/api_helper/api_end_points.dart';
import '../../../data/api_helper/api_helper.dart';
import '../../../data/values/utils.dart';
import '../../../data/values/validator.dart';
import '../../../routes/app_pages.dart';

class LogInController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  RxBool showPass = false.obs;
  RxBool isRemember = false.obs;

  /// validator log In
  void logInValidator() {
    final isValid = Validator.instance.loginValidation(
      email: email.text.trim(),
      password: password.text.trim(),
    );
    if (isValid) {
      loInApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// log In api
  Future<void> loInApi() async {
    try {
      // var body = {
      //   "email": email.text.trim(),
      //   "password": password.text.trim(),
      //   "deviceType": Utils.getPlatformType(),
      //   "deviceToken": 'empty',
      // };
      // apiHelper
      //     .postApi(ApiEndPoints.register, body)
      //     .apiResponse(
      //       (response) {
      //         debugPrint('loInApi Response:${response.data}');
      //         if (response.success == true) {
      //           Get.offAllNamed(Routes.dashBoardView);
      //         }
      //       },
      //       onError: (error) {
      //         Utils.toastMessage(message: error ?? '');
      //       },
      //     );
    } catch (e) {
      debugPrint('loInApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }
}
