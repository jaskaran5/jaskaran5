import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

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
}
