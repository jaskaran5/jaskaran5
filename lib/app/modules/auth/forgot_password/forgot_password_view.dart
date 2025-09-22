import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/modules/auth/forgot_password/forgot_password_controller.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../common/widgets/app_text.dart';
import '../../../common/widgets/app_text_field.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/internationalization/translation_keys.dart';
import '../../../data/values/styles/app_colors.dart';
import '../../../data/values/styles/dimens.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Container(
          constraints: BoxConstraints(minHeight: context.height),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.login),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: Dimens.edgeInsets24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                    text: TranslationKeys.forgotPassword.tr,
                    fontWeight: FontWeight.w700,
                    fontSize: Dimens.twentyFour,
                    textAlign: TextAlign.start,
                  ),
                  Dimens.boxH6,
                  AppText(
                    text: TranslationKeys.enterDetailBelow.tr,
                    fontWeight: FontWeight.w500,
                    fontSize: Dimens.twelve,
                    color: AppColors.colorA4A4A4,
                    textAlign: TextAlign.start,
                  ),
                  Dimens.boxH32,
                  AppTextField(
                    controller: controller.email,
                    text: TranslationKeys.emailAddress.tr,
                    prefixIcon: Padding(
                      padding: Dimens.edgeInsets14,
                      child: SvgPicture.asset(
                        Assets.sms,
                        height: Dimens.twentyFour,
                        width: Dimens.twentyFour,
                        colorFilter: ColorFilter.mode(
                          AppColors.colorA2A2A2,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  Dimens.boxH24,
                  CustomButton(
                    onTapButton: () {
                      controller.countdown.value = 60;
                      Get.toNamed(Routes.otpView);
                    },
                    buttonTitle: TranslationKeys.send.tr,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
