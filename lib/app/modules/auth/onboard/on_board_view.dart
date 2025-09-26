import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/modules/auth/onboard/onboard_controller.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation.dart';
import '../../../data/values/internationalization/translation_keys.dart';
import '../../../data/values/styles/dimens.dart';

class OnBoardView extends GetView<OnBoardController> {
  const OnBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        constraints: BoxConstraints(minHeight: context.height),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.home),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              /// Close the dropdown if open
              if (controller.showLanguageList.value) {
                controller.showLanguageList.value = false;
              }
            },
            child: Stack(
              children: [
                /// Main Content
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: Dimens.edgeInsets24,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Dimens.boxH20,
                        AppText(
                          text: TranslationKeys.letsFindYourProperty.tr,
                          fontWeight: FontWeight.w700,
                          fontSize: Dimens.twentyEight,
                        ),
                        Dimens.boxH34,
                        AppText(
                          text:
                              "Lorem ipsum dolor sit amet consectetur. Pulvinar maecenas sed risus viverra risus augue sagittis viverra. Vestibulum tincidunt sit pretium ut semper tempus integer.",
                          color: AppColors.colorA4A4A4,
                        ),
                        Dimens.boxH34,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: Dimens.six,
                          children: List.generate(3, (index) {
                            return Container(
                              width: index == 0 ? Dimens.seventeen : Dimens.six,
                              height: Dimens.six,
                              decoration: BoxDecoration(
                                color: index == 0
                                    ? AppColors.colorWhite
                                    : AppColors.colorWhite.withValues(
                                        alpha: 0.4,
                                      ),
                                borderRadius: BorderRadius.circular(
                                  Dimens.fifty,
                                ),
                              ),
                            );
                          }),
                        ),
                        Dimens.boxH34,
                        CustomButton(
                          buttonTitle: TranslationKeys.getStarted.tr,
                          onTapButton: () {
                            Get.toNamed(Routes.getStartView);
                          },
                        ),
                        Dimens.boxHeight(Get.height * .04),
                      ],
                    ),
                  ),
                ),

                /// Language Selector
                Positioned(
                  top: Dimens.twenty,
                  right: Dimens.ten,
                  child: Obx(() {
                    return InkWell(
                      onTap: () {
                        controller.showLanguageList.value =
                            !controller.showLanguageList.value;
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimens.fifty),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                          child: Container(
                            padding: Dimens.edgeInsets8,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.48),
                              border: Border.all(
                                color: Colors.black.withValues(alpha: 0.28),
                                width: Dimens.two,
                              ),
                              borderRadius: BorderRadius.circular(Dimens.fifty),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  controller.selectedLanguage.value.flag,
                                ),
                                Dimens.boxW6,
                                AppText(
                                  text: controller.selectedLanguage.value.label,
                                  fontWeight: FontWeight.w500,
                                  maxLines: 1,
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down_sharp,
                                  color: AppColors.colorWhite,
                                  size: Dimens.twentyFour,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                /// Language Dropdown
                Obx(() {
                  if (!controller.showLanguageList.value) {
                    return Dimens.box0;
                  }
                  return Positioned(
                    top: Dimens.seventy,
                    right: Dimens.ten,
                    child: Material(
                      color: Colors.transparent,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(Dimens.twelve),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                          child: Container(
                            padding: Dimens.edgeInsets8,
                            width: Get.width * 0.4,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.50),
                              border: Border.all(
                                color: Colors.black.withValues(alpha: 0.28),
                                width: Dimens.two,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: AppTranslations.languageList.map((
                                lang,
                              ) {
                                final isSelected =
                                    controller.selectedLanguage.value.label ==
                                    lang.label;
                                return GestureDetector(
                                  onTap: () {
                                    controller.selectedLanguage.value = lang;
                                    controller.showLanguageList.value = false;
                                    // controller.changeLanguage();
                                    AppTranslations.changeLanguage(
                                      languageCode: lang.code,
                                    );
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: Dimens.eight,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(
                                                lang.flag,
                                                width: Dimens.twentyFour,
                                                height: Dimens.twentyFour,
                                              ),
                                              SizedBox(width: Dimens.eight),
                                              AppText(
                                                text: lang.label,
                                                fontWeight: FontWeight.w500,
                                                fontSize: Dimens.twelve,
                                              ),
                                            ],
                                          ),
                                        ),
                                        SvgPicture.asset(
                                          isSelected
                                              ? Assets.seletedRadio
                                              : Assets.unSelectedRadio,
                                          height: Dimens.twenty,
                                          width: Dimens.twenty,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
