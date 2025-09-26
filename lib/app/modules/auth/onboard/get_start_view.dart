import 'dart:io';

import 'package:Gate01/app/common/widgets/common_web_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation_keys.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/styles/app_colors.dart';
import '../../../data/values/styles/dimens.dart';

class GetStartView extends StatelessWidget {
  const GetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          top: false,
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.login),
                fit: BoxFit.fitWidth,
              ),
            ),
            child: Padding(
              padding: Dimens.edgeInsets24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Dimens.boxHeight(Get.height * .3),
                  AppText(
                    text: TranslationKeys.letsFindYourProperty.tr,
                    fontWeight: FontWeight.w700,
                    fontSize: Dimens.twentyEight,
                    textAlign: TextAlign.start,
                  ),
                  Dimens.boxH34,
                  CustomButton(
                    onTapButton: () {
                      Get.toNamed(Routes.loginView);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: Dimens.ten,
                      children: [
                        SvgPicture.asset(Assets.sms),
                        AppText(
                          text: TranslationKeys.emailLogin.tr,
                          fontWeight: FontWeight.w600,
                          color: AppColors.color070C0F,
                        ),
                      ],
                    ),
                  ),
                  Dimens.boxH20,
                  CustomButton(
                    onTapButton: () {},
                    backgroundColor: AppColors.colorWhite.withValues(
                      alpha: .08,
                    ),
                    borderColor: AppColors.colorWhite.withValues(alpha: .08),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: Dimens.ten,
                      children: [
                        SvgPicture.asset(Assets.insta),
                        AppText(
                          text: TranslationKeys.continueWithInsta.tr,
                          fontWeight: FontWeight.w500,
                          color: AppColors.colorWhite,
                        ),
                      ],
                    ),
                  ),
                  Dimens.boxH20,
                  CustomButton(
                    onTapButton: () {},
                    backgroundColor: AppColors.colorWhite.withValues(
                      alpha: .08,
                    ),
                    borderColor: AppColors.colorWhite.withValues(alpha: .08),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: Dimens.ten,
                      children: [
                        SvgPicture.asset(Assets.fb),
                        AppText(
                          text: TranslationKeys.continueWithFb.tr,
                          fontWeight: FontWeight.w500,
                          color: AppColors.colorWhite,
                        ),
                      ],
                    ),
                  ),
                  if (Platform.isIOS) ...[
                    Dimens.boxH20,
                    CustomButton(
                      onTapButton: () {},
                      backgroundColor: AppColors.colorWhite.withValues(
                        alpha: .08,
                      ),
                      borderColor: AppColors.colorWhite.withValues(alpha: .08),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Dimens.ten,
                        children: [
                          SvgPicture.asset(Assets.apple),
                          AppText(
                            text: TranslationKeys.continueWithApple.tr,
                            fontWeight: FontWeight.w500,
                            color: AppColors.colorWhite,
                          ),
                        ],
                      ),
                    ),
                  ],
                  Dimens.boxH34,
                  Center(
                    child: AppText(
                      text: TranslationKeys.byContinuingGate01.tr,
                      color: AppColors.colorA4A4A4,
                      fontSize: Dimens.twelve,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Dimens.boxH2,
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: RichText(
                      softWrap: true,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        text: TranslationKeys.termsAndCondition.tr,
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.to(
                              () => CommonWebView(
                                appBarTitle:
                                    TranslationKeys.termsAndCondition.tr,
                              ),
                            );
                          },
                        style: TextStyle(
                          fontFamily: Constants.primaryFontFamily,
                          fontWeight: FontWeight.w600,
                          fontSize: Dimens.twelve,
                        ),

                        children: [
                          TextSpan(
                            text: TranslationKeys.and.tr,
                            style: TextStyle(
                              fontFamily: Constants.primaryFontFamily,
                              fontWeight: FontWeight.w400,
                              fontSize: Dimens.twelve,
                              color: AppColors.colorA4A4A4,
                            ),
                          ),
                          TextSpan(
                            text: TranslationKeys.privacyPolicies.tr,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.to(
                                  () => CommonWebView(
                                    appBarTitle:
                                        TranslationKeys.privacyPolicies.tr,
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Dimens.boxH10,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
