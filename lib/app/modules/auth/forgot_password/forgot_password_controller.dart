import 'dart:async';

import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_success_view.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/internationalization/translation_keys.dart';
import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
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
      countdown.value = 60;
      startCountdown();
      Get.toNamed(Routes.otpView);
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// used for otp validator.
  void otpValidator() {
    final isValid = Validator.instance.otpValidation(otp: otp.text.trim());
    if (isValid) {
      Get.offNamed(Routes.createPasswordView);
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
      Get.to(
        CommonSuccessView(
          successSvgPath: Assets.privacySuccess,
          title: TranslationKeys.passwordChanged.tr,
          subtitle: TranslationKeys.yourPasswordIsSuccess.tr,
          redirectionViewPath: Routes.loginView,
        ),
      );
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
      Get.to(
        CommonSuccessView(
          successSvgPath: Assets.privacySuccess,
          title: TranslationKeys.passwordChanged.tr,
          subtitle: TranslationKeys.yourPasswordIsSuccess.tr,
          redirectionViewPath: '',
        ),
      );
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }
}
