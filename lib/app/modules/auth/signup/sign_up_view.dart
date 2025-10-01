import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/common/widgets/custom_social_view.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/modules/auth/signup/sign_up_controller.dart';
import 'package:Gate01/app/routes/app_pages.dart';

import 'package:get/get.dart';

import '../../../data/values/internationalization/translation_keys.dart';
import '../../../common/widgets/app_text.dart';
import '../../../data/values/styles/app_colors.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Container(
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
                children: [
                  Dimens.boxHeight(Get.height * .22),
                  AppText(
                    text: TranslationKeys.signUp.tr,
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
                  Dimens.boxH20,
                  Obx(() {
                    return AppTextField(
                      controller: controller.password,
                      text: TranslationKeys.password.tr,
                      isObscure: !controller.showPass.value,
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.lock,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                      suffixIcon: Obx(() {
                        return InkWell(
                          onTap: () {
                            controller.showPass.value =
                                !controller.showPass.value;
                          },
                          child: Padding(
                            padding: Dimens.edgeInsets14,
                            child: SvgPicture.asset(
                              controller.showPass.value
                                  ? Assets.eye
                                  : Assets.eyeSlash,
                              height: Dimens.twentyFour,
                              width: Dimens.twentyFour,
                            ),
                          ),
                        );
                      }),
                    );
                  }),
                  Dimens.boxH20,
                  Obx(() {
                    return AppTextField(
                      controller: controller.confirmPassword,
                      text: TranslationKeys.confirmPassword.tr,
                      isObscure: !controller.showPass.value,
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.lock,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                      suffixIcon: Obx(() {
                        return InkWell(
                          onTap: () {
                            controller.showConfirmPass.value =
                                !controller.showConfirmPass.value;
                          },
                          child: Padding(
                            padding: Dimens.edgeInsets14,
                            child: SvgPicture.asset(
                              controller.showConfirmPass.value
                                  ? Assets.eye
                                  : Assets.eyeSlash,
                              height: Dimens.twentyFour,
                              width: Dimens.twentyFour,
                            ),
                          ),
                        );
                      }),
                    );
                  }),
                  Dimens.boxH20,
                  CustomButton(
                    onTapButton: () {
                      controller.signupValidator();
                    },
                    buttonTitle: TranslationKeys.signUp.tr,
                  ),
                  Dimens.boxH24,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: Dimens.eight,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                          height: Dimens.one,
                          color: AppColors.colorWhite.withValues(alpha: .08),
                        ),
                      ),
                      AppText(
                        text: TranslationKeys.orContinueWith.tr,
                        textAlign: TextAlign.center,
                        fontSize: Dimens.twelve,
                        color: AppColors.colorWhite.withValues(alpha: .38),
                        maxLines: 1,
                      ),
                      Expanded(
                        child: Container(
                          height: Dimens.one,
                          color: AppColors.colorWhite.withValues(alpha: .08),
                        ),
                      ),
                    ],
                  ),
                  Dimens.boxH24,
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomSocialView(
                          assetImage: Assets.fbLarge,
                          padding: Dimens.edgeInsets18,
                          onTap: () {},
                        ),
                        CustomSocialView(
                          assetImage: Assets.insta,
                          onTap: () {},
                        ),
                        if (Platform.isIOS)
                          CustomSocialView(
                            assetImage: Assets.apple,
                            onTap: () {},
                          ),
                      ],
                    ),
                  ),
                  Dimens.boxH34,
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: RichText(
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: TranslationKeys.alreadyHaveAccount.tr,
                        style: TextStyle(
                          fontSize: Dimens.fifteen,
                          color: AppColors.colorA4A4A4,
                          fontFamily: Constants.primaryFontFamily,
                        ),
                        children: [
                          TextSpan(
                            text: TranslationKeys.signIn.tr,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.offAllNamed(Routes.loginView);
                              },
                            style: TextStyle(
                              fontSize: Dimens.fifteen,
                              fontWeight: FontWeight.w600,
                              color: AppColors.colorWhite,
                              fontFamily: Constants.primaryFontFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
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
