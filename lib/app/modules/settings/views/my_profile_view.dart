import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/modules/auth/create_profile/create_profile_binding.dart';
import 'package:Gate01/app/modules/auth/create_profile/create_profile_controller.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../common/widgets/custom_cache_network_image.dart';

class MyProfileView extends GetView<DashBoardController> {
  const MyProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: Dimens.edgeInsets20,
            child: Obx(() {
              return Column(
                spacing: Dimens.twenty,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Padding(
                        padding: Dimens.edgeInsets0.copyWith(
                          top: Dimens.twentyFour,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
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
                                      controller
                                              .profileData
                                              .value
                                              ?.userProfile !=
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
                            AppText(
                              text:
                                  "${controller.profileData.value?.firstName?.capitalizeFirst ?? ''} ${controller.profileData.value?.lastName?.capitalizeFirst ?? ''}",
                              fontWeight: FontWeight.w600,
                              maxLines: 1,
                            ),
                            if (controller.profileData.value?.email !=
                                null) ...[
                              Dimens.boxH4,

                              AppText(
                                text: controller.profileData.value?.email ?? '',
                                fontSize: Dimens.twelve,
                                maxLines: 1,
                                color: AppColors.colorWhite.withValues(
                                  alpha: .6,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: SvgPicture.asset(Assets.back),
                        ),
                      ),
                    ],
                  ),
                  Dimens.boxH10,
                  if (controller.profileData.value?.about != null)
                    Container(
                      padding: Dimens.edgeInsets16,
                      width: Get.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimens.eighteen),
                        color: AppColors.color1C1C20,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Dimens.fourteen,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: TranslationKeys.aboutMe.tr,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.start,
                            maxLines: 1,
                          ),
                          AppText(
                            text: controller.profileData.value?.about ?? '',
                            fontWeight: FontWeight.w500,
                            fontSize: Dimens.twelve,
                            color: AppColors.colorE3E3E3.withValues(alpha: .5),
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),
                    ),
                  Container(
                    padding: Dimens.edgeInsets16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimens.eighteen),
                      color: AppColors.color1C1C20,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: Dimens.twentyFour,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (controller.profileData.value?.phoneNumber != null)
                          item(
                            assetName: Assets.call,
                            title: TranslationKeys.phoneNumber.tr,
                            subTitle:
                                '${controller.profileData.value?.countryCode ?? ''} ${controller.profileData.value?.phoneNumber ?? ''}',
                          ),

                        item(
                          assetName: Assets.location,
                          title: TranslationKeys.homeAddress.tr,
                          subTitle: controller.profileData.value?.address ?? '',
                        ),
                        if (controller.profileData.value?.gender != null)
                          item(
                            assetName: Assets.gender,
                            title: TranslationKeys.gender.tr,
                            subTitle:
                                controller
                                    .profileData
                                    .value
                                    ?.gender
                                    ?.capitalizeFirst ??
                                '',
                          ),
                      ],
                    ),
                  ),
                  Dimens.box0,
                  CustomButton(
                    onTapButton: () async {
                      if (!Get.isRegistered<CreateProfileController>()) {
                        CreateProfileBinding().dependencies();
                      }
                      Get.find<CreateProfileController>().storeEditValues(
                        model: controller.profileData.value,
                      );
                      final value = await Get.toNamed(
                        Routes.createProfileView,
                        arguments: true,
                      );

                      if (value != null) {
                        controller.getProfile();
                      }
                    },
                    buttonTitle: TranslationKeys.editProfile.tr,
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Row item({
    required String assetName,
    required String title,
    required String subTitle,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Dimens.twelve,
      children: [
        SvgPicture.asset(
          assetName,
          height: Dimens.twentyFour,
          width: Dimens.twentyFour,
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Dimens.three,
            children: [
              AppText(
                text: title,
                textAlign: TextAlign.start,
                maxLines: 1,
                fontSize: Dimens.twelve,
                color: AppColors.colorE4E4E4,
              ),
              AppText(
                text: subTitle,
                textAlign: TextAlign.start,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
