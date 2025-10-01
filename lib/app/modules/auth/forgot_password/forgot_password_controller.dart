import 'dart:async';

import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_success_view.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/internationalization/translation_keys.dart';
import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;
  final email = TextEditingController();
  final otp = TextEditingController();
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  RxBool showPass = false.obs;
  RxBool showOldPass = false.obs;
  RxBool showConfirmPass = false.obs;

  RxInt countdown = 60.obs;
  Timer? _timer;

  /// start counting.
  void startCountdown() {
    _timer?.cancel();

    countdown.value = 60;

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (countdown.value == 0) {
        timer.cancel();
        countdown.value = 60;
      } else {
        countdown.value--;
      }
    });
  }

  /// email validator
  void emailValidator() {
    final isValid = Validator.instance.emailValidator(email: email.text.trim());
    if (isValid) {
      forgotApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// used for otp validator.
  void otpValidator() {
    final isValid = Validator.instance.otpValidation(otp: otp.text.trim());
    if (isValid) {
      verifyOtpApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// used for new password validator.
  void newPasswordValidator() {
    final isValid = Validator.instance.createPasswordValidator(
      newPass: newPassword.text.trim(),
      confirmPass: confirmPassword.text.trim(),
    );
    if (isValid) {
      resetPasswordApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// change password validator.
  void changePasswordValidator() {
    final isValid = Validator.instance.changePasswordValidator(
      oldPass: oldPassword.text.trim(),
      newPass: newPassword.text.trim(),
      confirmPass: confirmPassword.text.trim(),
    );
    if (isValid) {
      changePasswordApi();
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// forgot api .
  Future<void> forgotApi() async {
    try {
      var body = {'email': email.text.trim()};
      apiHelper
          .postApi(ApiEndPoints.forgotPassword, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                if (response.data != null) {
                  final token = response.data['token'];
                  LocalStorage.instance.write(
                    keyName: Constants.authToken,
                    value: "Bearer $token",
                  );
                  otp.clear();
                  Utils.toastMessage(
                    message: response.message ?? '',
                    isError: false,
                  );
                  countdown.value = 60;
                  startCountdown();
                  Get.toNamed(Routes.otpView);
                }
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('forgotApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// verify otp api .
  Future<void> verifyOtpApi() async {
    try {
      var body = {'otp': otp.text.trim()};
      apiHelper
          .postApi(ApiEndPoints.verifyOtp, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                newPassword.clear();
                confirmPassword.clear();
                Utils.toastMessage(
                  message: response.message ?? '',
                  isError: false,
                );
                Get.offNamed(Routes.createPasswordView);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('verifyOtpApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// Reset password  api .
  Future<void> resetPasswordApi() async {
    try {
      var body = {'password': confirmPassword.text.trim()};
      apiHelper
          .postApi(ApiEndPoints.resetPassword, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                Get.to(
                  () => CommonSuccessView(
                    successSvgPath: Assets.privacySuccess,
                    title: TranslationKeys.passwordChanged.tr,
                    subtitle: TranslationKeys.yourPasswordIsSuccess.tr,
                    redirectionViewPath: Routes.loginView,
                  ),
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('resetPasswordApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// ReSent Otp api .
  Future<void> reSendOtpApi() async {
    try {
      apiHelper
          .postApi(ApiEndPoints.reSentOtp, null)
          .apiResponse(
            (response) {
              if (response.success == true) {
                startCountdown();
                Utils.toastMessage(
                  message: response.message ?? '',
                  isError: false,
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('resetPasswordApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// Change password  api .
  Future<void> changePasswordApi() async {
    try {
      var body = {
        "oldPassword": oldPassword.text.trim(),
        'password': confirmPassword.text.trim(),
      };
      apiHelper
          .postApi(ApiEndPoints.changePassword, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                Get.to(
                  () => CommonSuccessView(
                    successSvgPath: Assets.privacySuccess,
                    title: TranslationKeys.passwordChanged.tr,
                    subtitle: TranslationKeys.yourPasswordIsSuccess.tr,
                    redirectionViewPath: '',
                  ),
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e) {
      debugPrint('changePasswordApi exception:$e');
      Utils.toastMessage(message: e.toString());
    }
  }
}
