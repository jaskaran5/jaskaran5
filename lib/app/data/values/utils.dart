import 'dart:io';

import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/widgets/app_text.dart';

abstract class Utils {
  /// check internet.
  static Future<bool> hasNetwork() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.first == ConnectivityResult.none) {
      return false;
    } else {
      return true;
    }
  }

  /// show loading
  static void loadingDialog() async {
    closeDialog();
    debugPrint('Dialog Showing >>>>. ${Get.isDialogOpen}');
    await Get.dialog(
      barrierDismissible: false,
      Center(child: CircularProgressIndicator(color: AppColors.colorD6FF41)),
    );
  }

  ///close loading
  static void closeDialog() {
    if (Get.isDialogOpen == true) {
      debugPrint('Dialog Open >>>>. ${Get.isDialogOpen}');
      Get.close(1);
    } else {
      debugPrint('Dialog Not Open >>>>. ${Get.isDialogOpen}');
    }
  }

  /// check keyboard is open.
  static void closeKeyboard() {
    final currentFocus = Get.focusScope;
    if (currentFocus?.hasPrimaryFocus == true) {
      currentFocus?.unfocus();
    }
  }

  /// show message error or success.
  static SnackbarController toastMessage({
    required String message,
    bool isError = true,
  }) {
    Get.closeAllSnackbars();
    return Get.rawSnackbar(
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.transparent,
      margin: Dimens.edgeInsetsSH14V15,
      padding: Dimens.edgeInsets14,
      borderRadius: Dimens.ten,
      duration: const Duration(seconds: 3),
      messageText: Container(
        padding: Dimens.edgeInsets8,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Dimens.ten),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.3),
              blurRadius: Dimens.four,
              offset: const Offset(0.0, 2.0),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Dimens.ten,
          children: [
            Container(
              padding: Dimens.edgeInsets8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimens.ten),
                color: isError
                    ? Colors.red.withValues(alpha: 0.2)
                    : Colors.green.withValues(alpha: 0.2),
              ),
              child: Icon(
                isError ? Icons.error : Icons.done_all,
                color: isError ? Colors.red : Colors.green,
              ),
            ),

            Expanded(
              child: AppText(
                text: message,
                textAlign: TextAlign.left,
                fontSize: Dimens.fifteen,
                color: isError ? Colors.red : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// used to get the platform type
  static String getPlatformType() {
    return Platform.isAndroid ? 'android' : 'ios';
  }

  /// used to get the bottom sheet
  static Future appBottomSheet({
    required Widget content,
    Color? backGroundColor,
    double? borderRadius,
    bool shoShadow = true,
    bool isDismissible = true,
    bool isScroll = false,
  }) {
    return Get.bottomSheet(
      DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(borderRadius ?? Dimens.fifteen),
            topRight: Radius.circular(borderRadius ?? Dimens.fifteen),
          ),
          boxShadow: [
            if (shoShadow)
              BoxShadow(
                color: AppColors.colorD6FF41.withValues(alpha: .18),
                blurRadius: Dimens.ninety,
                offset: Offset(0, 0),
                blurStyle: BlurStyle.outer,
              ),
          ],
        ),
        child: SafeArea(child: content),
      ),
      backgroundColor: backGroundColor ?? AppColors.color121214,
      isDismissible: isDismissible,
      isScrollControlled: isScroll,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(borderRadius ?? Dimens.fifteen),
          topRight: Radius.circular(borderRadius ?? Dimens.fifteen),
        ),
      ),
    );
  }
}
