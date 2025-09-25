import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/modules/auth/forgot_password/forgot_password_controller.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart' show Pinput, PinTheme;

import '../../../../common/widgets/app_text.dart';
import '../../../../data/values/assets.dart';
import '../../../../data/values/constants.dart';
import '../../../../data/values/internationalization/translation_keys.dart';
import '../../../../data/values/styles/app_colors.dart';
import '../../../../data/values/styles/dimens.dart';

class OtpView extends GetView<ForgotPasswordController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(minHeight: Get.size.height),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.login),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: Dimens.edgeInsets24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Dimens.boxHeight(Get.mediaQuery.viewPadding.bottom),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(
                      Assets.lightBack,
                      height: Dimens.fortyOne,
                      width: Dimens.fortyOne,
                    ),
                  ),
                  Dimens.boxHeight(Get.height * .2),
                  AppText(
                    text: TranslationKeys.verificationCode.tr,
                    fontWeight: FontWeight.w700,
                    fontSize: Dimens.twentyFour,
                    textAlign: TextAlign.start,
                  ),
                  Dimens.boxH6,
                  AppText(
                    text: TranslationKeys.enterOtpShare.tr,
                    fontWeight: FontWeight.w500,
                    fontSize: Dimens.twelve,
                    color: AppColors.colorA4A4A4,
                    textAlign: TextAlign.start,
                  ),
                  Dimens.boxH32,
                  Pinput(
                    keyboardType: TextInputType.number,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    autofocus: false,
                    controller: controller.otp,
                    defaultPinTheme: PinTheme(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.color313136,
                          width: Dimens.one,
                        ),
                        color: AppColors.color1C1C20,
                        borderRadius: BorderRadius.all(
                          Radius.circular(Dimens.twelve),
                        ),
                      ),
                      height: Dimens.sixtyEight,
                      width: Dimens.sixtyEight,
                      padding: Dimens.edgeInsetsSH14V15,
                      textStyle: TextStyle(
                        fontSize: Dimens.fourteen,
                        fontWeight: FontWeight.w600,
                        color: AppColors.colorWhite,
                        fontFamily: Constants.primaryFontFamily,
                      ),
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    closeKeyboardWhenCompleted: true,
                    length: 4,
                    textInputAction: TextInputAction.next,
                  ),
                  Dimens.boxH24,
                  CustomButton(
                    onTapButton: () {
                      controller.otpValidator();
                    },
                    buttonTitle: TranslationKeys.submit.tr,
                  ),
                  Dimens.boxH24,
                  Center(
                    child: AppText(
                      text: TranslationKeys.didNotReceiveOtp.tr,
                      fontWeight: FontWeight.w500,
                      color: AppColors.colorA4A4A4,
                      maxLines: 1,
                    ),
                  ),
                  Dimens.boxH4,
                  Obx(() {
                    return InkWell(
                      onTap: () {
                        if (controller.countdown.value == 60) {
                          controller.reSendOtpApi();
                        }
                      },
                      child: Center(
                        child: AppText(
                          text: controller.countdown.value < 60
                              ? '${TranslationKeys.resendIn.tr}${controller.countdown.value.toString().padLeft(2, '0')}'
                              : TranslationKeys.resend.tr,
                          fontWeight: FontWeight.w600,
                          color: AppColors.colorD6FF41,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
