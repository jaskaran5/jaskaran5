import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Utils {
  static Future<bool> hasNetwork() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.first == ConnectivityResult.none) {
      return false;
    } else {
      return true;
    }
  }

  static void loadingDialog() async {
    closeDialog();
    debugPrint('Dialog Showing >>>>. ${Get.isDialogOpen}');
    await Get.dialog(
      barrierDismissible: false,
      Center(child: CircularProgressIndicator(color: AppColors.colorD6FF41)),
    );
  }

  static void closeDialog() {
    if (Get.isDialogOpen == true) {
      debugPrint('Dialog Open >>>>. ${Get.isDialogOpen}');
      Get.close(1);
    } else {
      debugPrint('Dialog Not Open >>>>. ${Get.isDialogOpen}');
    }
  }

  static void closeKeyboard() {
    final currentFocus = Get.focusScope;
    if (currentFocus?.hasPrimaryFocus == true) {
      currentFocus?.unfocus();
    }
  }
}
