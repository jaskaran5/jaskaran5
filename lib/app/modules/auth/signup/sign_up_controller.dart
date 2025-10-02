import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  RxBool showPass = false.obs;
  RxBool showConfirmPass = false.obs;

  /// validator signup
  void signupValidator() {
    final isValid = Validator.instance.signUpValidator(
      email: email.text.trim(),
      password: password.text.trim(),
      confirmPassword: confirmPassword.text.trim(),
    );
    if (isValid) {
      signUpApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// signup api
  Future<void> signUpApi() async {
    try {
      final selectedLang = AppTranslations.getSelectedLanguage();
      var body = {
        "email": email.text.trim(),
        "password": password.text.trim(),
        "deviceType": Utils.getPlatformType(),
        "deviceToken": 'empty',
        "language": selectedLang?.code ?? 'fr',
      };
      LocalStorage.instance.removeValue(keyName: Constants.authToken);
      apiHelper
          .postApi(ApiEndPoints.register, body)
          .apiResponse(
            (response) {
              debugPrint('Signup api Response:${response.data}');
              if (response.success == true) {
                if (response.data != null) {
                  LocalStorage.instance.write(
                    keyName: Constants.authToken,
                    value: "Bearer ${response.data['token'].toString()}",
                  );
                }
                Get.toNamed(Routes.createProfileView);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('Signup api exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }
}
