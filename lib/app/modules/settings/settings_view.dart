import 'package:Gate01/app/data/values/extenshions.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:Gate01/app/modules/settings/setting_bindings.dart';
import 'package:Gate01/app/modules/settings/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/common/widgets/setting_tile.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../common/widgets/common_web_view.dart';
import '../../common/widgets/custom_bottom_sheet.dart' show CustomBottomSheet;
import '../../common/widgets/custom_button.dart';
import '../../data/api_helper/api_end_points.dart';
import '../../data/values/utils.dart';

class SettingsView extends GetView<DashBoardController> {
  SettingsView({super.key}) {
    if (!Get.isRegistered<SettingController>()) {
      SettingBindings().dependencies();
    }
  }
  final settingController = Get.find<SettingController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(
        title: TranslationKeys.settings.tr,
        showBackButton: false,
      ),
      body: PopScope(
        canPop: false,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: Dimens.edgeInsets20.copyWith(bottom: Get.height * .1),
              child: Obx(() {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Dimens.twenty,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.myProfileView);
                      },
                      child: Column(
                        children: [
                          Center(
                            child: Container(
                              height: Dimens.ninety,
                              width: Dimens.ninety,
                              padding: Dimens.edgeInsets3,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.colorD6FF41,
                                  width: Dimens.one,
                                ),
                              ),
                              child: CustomCacheNetworkImage(
                                img:
                                    controller.profileData.value?.userProfile !=
                                        null
                                    ? "${ApiEndPoints.imageBaseUrl}${controller.profileData.value?.userProfile ?? ''}"
                                    : '',
                                size: Dimens.eighty + Dimens.four,
                                imageRadius: Dimens.eighty + Dimens.four,

                                userName:
                                    controller.profileData.value?.firstName ??
                                    '',
                              ),
                            ),
                          ),
                          Dimens.boxH16,
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Dimens.one,
                            children: [
                              AppText(
                                text:
                                    "${controller.profileData.value?.firstName?.capitalizeFirst ?? ''} ${controller.profileData.value?.lastName?.capitalizeFirst ?? ''}",
                                fontWeight: FontWeight.w600,
                                maxLines: 1,
                              ),
                              Icon(
                                Icons.keyboard_arrow_right,
                                size: Dimens.sixteen,
                                color: AppColors.colorWhite,
                              ),
                            ],
                          ),
                          if (controller.profileData.value?.email != null) ...[
                            Dimens.boxH4,
                            AppText(
                              text: controller.profileData.value?.email ?? '',
                              fontSize: Dimens.twelve,
                              maxLines: 1,
                              color: AppColors.colorWhite.withValues(alpha: .6),
                            ),
                          ],
                        ],
                      ),
                    ),

                    Dimens.box0,
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.choosePlanView, arguments: true);
                      },
                      child: Container(
                        padding: Dimens.edgeInsets14,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimens.eighteen),
                          gradient: AppColors.subscriptionColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: .06),
                              offset: Offset(0, 4),
                              blurRadius: Dimens.eighteen,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                spacing: Dimens.four,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    spacing: Dimens.five,
                                    children: [
                                      AppText(
                                        text: TranslationKeys.subscription.tr,
                                        textAlign: TextAlign.start,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.color121214,
                                      ),
                                      AppText(
                                        text: '\$4.99/Month',
                                        textAlign: TextAlign.start,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.color121214,
                                        fontSize: Dimens.twelve,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: Dimens.one,
                              children: [
                                AppText(
                                  text: '27 ${TranslationKeys.daysLeft.tr}',
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.color121214,
                                  maxLines: 1,
                                ),
                                Icon(
                                  Icons.keyboard_arrow_right,
                                  size: Dimens.twentyFour,
                                  color: AppColors.color121214,
                                  weight: Dimens.ten,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    SettingTile(
                      assetName: Assets.bell,
                      title: TranslationKeys.notifications.tr,
                      subTitle: TranslationKeys.setYourNotification.tr,
                      toggleValue: controller.enableNotification.value,
                      onToggleChange: (value) {
                        settingController.changeNotification(
                          notificationEnable: value ? 1 : 0,
                          controller: controller,
                        );
                      },
                    ),
                    if (controller.profileData.value?.loginType
                            ?.toLowerCase() ==
                        'normal')
                      SettingTile(
                        assetName: Assets.changePass,
                        title: TranslationKeys.changePassword.tr,
                        subTitle: TranslationKeys.resetYourPassword.tr,
                        onTap: () {
                          Get.toNamed(Routes.changePasswordView);
                        },
                      ),

                    SettingTile(
                      assetName: Assets.document,
                      title: TranslationKeys.termsAndCondition.tr,
                      subTitle: TranslationKeys.viewTermsAndConditions.tr,
                      onTap: () {
                        Get.to(
                          () => CommonWebView(
                            appBarTitle: TranslationKeys.termsAndCondition.tr,
                          ),
                        );
                      },
                    ),

                    SettingTile(
                      assetName: Assets.calling,
                      title: TranslationKeys.contactUs.tr,
                      subTitle: TranslationKeys.reachOutSupportTeam.tr,
                      onTap: () {
                        settingController.clearContactUsFields();
                        Get.toNamed(Routes.contactUsView);
                      },
                    ),

                    SettingTile(
                      assetName: Assets.translator,
                      title: TranslationKeys.language.tr,
                      subTitle: TranslationKeys.changeLanguageSettings.tr,
                      onTap: () {
                        Get.toNamed(Routes.changeLanguageView);
                      },
                    ),
                    CustomButton(
                      onTapButton: () {
                        Utils.appBottomSheet(
                          borderRadius: Dimens.thirtyTwo,
                          content: CustomBottomSheet(
                            title: ''
                                .capitalizeEachWord(
                                  TranslationKeys.deleteAccount,
                                )
                                .tr,
                            subTitle: TranslationKeys.deleteAccountSubTitle.tr,
                            svgPath: Assets.deleteAccount,
                            actionButtonTitle: TranslationKeys.delete.tr,
                            onTapSuccess: () {
                              settingController.deleteAccountApi();
                            },
                          ),
                        );
                      },
                      buttonTitle: TranslationKeys.deleteAccount.tr,
                      borderColor: Colors.red,
                      buttonTextColor: Colors.red,
                      backgroundColor: Colors.transparent,
                      buttonTextWeight: FontWeight.w600,
                    ),
                    CustomButton(
                      onTapButton: () {
                        Utils.appBottomSheet(
                          borderRadius: Dimens.thirtyTwo,
                          content: CustomBottomSheet(
                            title:
                                "${''.capitalizeEachWord(TranslationKeys.logOut).tr}?",
                            subTitle:
                                'Lorem ipsum dolor sit amet consectetur. Adipiscing maecenas netus non at urna dictum.',
                            svgPath: Assets.logout,
                            actionButtonTitle: TranslationKeys.yes.tr,
                            onTapSuccess: () {
                              settingController.logOutApi();
                            },
                          ),
                        );
                      },
                      buttonTitle: TranslationKeys.logOut.tr,
                      borderColor: AppColors.colorD6FF41,
                      buttonTextColor: AppColors.colorD6FF41,
                      backgroundColor: Colors.transparent,
                      buttonTextWeight: FontWeight.w600,
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
