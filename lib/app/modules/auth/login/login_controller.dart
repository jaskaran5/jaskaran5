import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/login_model.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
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

  @override
  void onInit() {
    super.onInit();
    getRememberMe();
  }

  /// validator log In
  void logInValidator() {
    final isValid = Validator.instance.loginValidation(
      email: email.text.trim(),
      password: password.text.trim(),
    );
    if (isValid) {
      storeRememberMe();
      loInApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// log In api
  Future<void> loInApi() async {
    try {
      final selectedLang = AppTranslations.getSelectedLanguage();
      var body = {
        "email": email.text.trim(),
        "password": password.text.trim(),
        "deviceType": Utils.getPlatformType(),
        "deviceToken": 'empty',
        "language": selectedLang?.code ?? 'en',
      };
      apiHelper
          .postApi(ApiEndPoints.login, body)
          .apiResponse(
            (response) {
              debugPrint('loInApi Response:${response.data}');
              if (response.success == true) {
                if (response.data != null) {
                  final result = LogInModel.fromJson(
                    response.data as Map<String, dynamic>,
                  );
                  LocalStorage.instance.write(
                    keyName: Constants.authToken,
                    value: "Bearer ${result.token}",
                  );
                  if (result.isProfile == 1) {
                    Get.toNamed(Routes.createProfileView);
                  } else if (result.isProfile == 2) {
                    LocalStorage.instance.write(
                      keyName: Constants.isLogin,
                      value: true,
                    );
                    Get.offAllNamed(Routes.dashBoardView);
                    // Get.toNamed(Routes.choosePlanView);
                  } else {
                    // Get.toNamed(Routes.propertyPreferenceView);
                  }
                }
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('loInApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// store remember me data
  void storeRememberMe() {
    if (isRemember.value) {
      LocalStorage.instance.write(
        keyName: Constants.rememberMe,
        value: {'email': email.text.trim(), 'password': password.text.trim()},
      );
    } else {
      LocalStorage.instance.removeValue(keyName: Constants.rememberMe);
    }
  }

  /// get the  remember me data
  void getRememberMe() async {
    final Map<String, dynamic>? values = LocalStorage.instance
        .getValue<Map<String, dynamic>>(keyName: Constants.rememberMe);
    if (values != null) {
      email.text = values['email'];
      password.text = values['password'];
      isRemember.value = true;
    }
  }
}
