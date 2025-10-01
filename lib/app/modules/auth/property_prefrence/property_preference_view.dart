import 'dart:math' as math;

import 'package:Gate01/app/common/widgets/search_location_common_view.dart';
import 'package:Gate01/app/modules/auth/property_prefrence/property_preference_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/common/widgets/custom_property_view.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../common/widgets/custom_property_select_tile.dart';
import '../../../data/values/constants.dart';
import '../../../data/values/local_storage.dart';

class PropertyPreferenceView extends StatelessWidget {
  const PropertyPreferenceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(
        title: TranslationKeys.propertyPreference.tr,
        actions: [
          GestureDetector(
            onTap: () {
              LocalStorage.instance.write(
                keyName: Constants.isLogin,
                value: true,
              );
              Get.offAllNamed(Routes.dashBoardView);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: TranslationKeys.skip.tr,
                  fontSize: Dimens.twelve,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                  color: AppColors.colorD6FF41,
                ),
                Transform.rotate(
                  angle: -math.pi / 2,
                  child: SvgPicture.asset(
                    Assets.arrowDown,
                    height: Dimens.fifteen,
                    width: Dimens.fifteen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: GetBuilder<PropertyPreferenceController>(
          assignId: true,
          builder: (controller) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomPropertyView(
                    heading: TranslationKeys.areYouLookingTo.tr,
                    list: controller.lookingForList,
                    onTap: controller.selectLookingTo,
                  ),
                  Divider(
                    color: AppColors.colorWhite.withValues(alpha: .06),
                    thickness: Dimens.two,
                  ),

                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: Dimens.eighteen,
                      children: [
                        AppText(
                          text: TranslationKeys.preferredLocationCity.tr,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                        SearchLocationCommonField(
                          controller: controller.searchLocation,
                          suffixIcon: Padding(
                            padding: Dimens.edgeInsets14,
                            child: SvgPicture.asset(
                              Assets.search,
                              height: Dimens.twentyFour,
                              width: Dimens.twentyFour,
                            ),
                          ),
                          onlyCities: true,
                          hintText: TranslationKeys.searchLocation.tr,
                          onSelect: controller.addLocationIfNotExists,
                        ),
                        if (controller.locationsList.isNotEmpty)
                          Wrap(
                            spacing: Dimens.twelve,
                            runSpacing: Dimens.twelve,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            alignment: WrapAlignment.start,
                            runAlignment: WrapAlignment.start,
                            children: controller.locationsList
                                .map(
                                  (e) => CustomPropertySelectTile(
                                    title: e.fullAddress,
                                    isFromLocation: true,
                                    onRemove: controller.removeLocation,
                                    showImage: false,
                                  ),
                                )
                                .toList(),
                          ),
                      ],
                    ),
                  ),
                  Divider(
                    color: AppColors.colorWhite.withValues(alpha: .06),
                    thickness: Dimens.two,
                  ),
                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Dimens.eighteen,
                      children: [
                        AppText(
                          text: TranslationKeys.yourBudgetRange.tr,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                        RangeSlider(
                          min: 0,
                          max: 10,
                          values: RangeValues(4, 8),
                          onChanged: (value) {},
                          activeColor: AppColors.colorD6FF41,
                          inactiveColor: AppColors.colorWhite.withValues(
                            alpha: .38,
                          ),
                        ),
                        Row(
                          spacing: Dimens.eighteen,
                          children: [
                            Expanded(
                              child: Container(
                                padding: Dimens.edgeInsetsSH14V15,
                                decoration: BoxDecoration(
                                  color: AppColors.color1C1C20,
                                  borderRadius: BorderRadius.circular(
                                    Dimens.twelve,
                                  ),
                                  border: Border.all(
                                    color: AppColors.colorWhite.withValues(
                                      alpha: .06,
                                    ),
                                    width: Dimens.one,
                                  ),
                                ),
                                child: AppText(
                                  text: '\$120',
                                  fontWeight: FontWeight.w600,
                                  fontSize: Dimens.twelve,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: Dimens.edgeInsetsSH14V15,
                                decoration: BoxDecoration(
                                  color: AppColors.color1C1C20,
                                  borderRadius: BorderRadius.circular(
                                    Dimens.twelve,
                                  ),
                                  border: Border.all(
                                    color: AppColors.colorWhite.withValues(
                                      alpha: .06,
                                    ),
                                    width: Dimens.one,
                                  ),
                                ),
                                child: AppText(
                                  text: '\$150',
                                  fontWeight: FontWeight.w600,
                                  fontSize: Dimens.twelve,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: AppColors.colorWhite.withValues(alpha: .06),
                    thickness: Dimens.two,
                  ),
                  // CustomPropertyView(
                  //   onTap:(selectedData) {
                  //
                  //   },
                  //   heading: TranslationKeys.typeOfProperty.tr,
                  //   list: [
                  //     {'title': 'Apartment'},
                  //     {'title': 'House'},
                  //     {'title': 'Villa'},
                  //     {'title': 'Studio'},
                  //     {'title': 'Townhouse'},
                  //     {'title': 'Commercial'},
                  //     {'title': 'Land'},
                  //   ],
                  // ),
                  Divider(
                    color: AppColors.colorWhite.withValues(alpha: .06),
                    thickness: Dimens.two,
                  ),
                  Obx(() {
                    return Padding(
                      padding: Dimens.edgeInsets20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Dimens.eighteen,
                        children: [
                          AppText(
                            text: TranslationKeys.preferredSizeRange.tr,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                          // CustomToggleButton(
                          //   isSqftSelected: controller.isSqrFeet.value,
                          //   onToggle: (value) {
                          //     controller.isSqrFeet.value = value;
                          //   },
                          // ),
                          RangeSlider(
                            min: 0,
                            max: 10,
                            values: RangeValues(4, 8),
                            onChanged: (value) {},
                            activeColor: AppColors.colorD6FF41,
                            inactiveColor: AppColors.colorWhite.withValues(
                              alpha: .38,
                            ),
                          ),
                          Row(
                            spacing: Dimens.eighteen,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: Dimens.edgeInsetsSH14V15,
                                  decoration: BoxDecoration(
                                    color: AppColors.color1C1C20,
                                    borderRadius: BorderRadius.circular(
                                      Dimens.twelve,
                                    ),
                                    border: Border.all(
                                      color: AppColors.colorWhite.withValues(
                                        alpha: .06,
                                      ),
                                      width: Dimens.one,
                                    ),
                                  ),
                                  child: AppText(
                                    text:
                                        '\$120 m²',
                                    fontWeight: FontWeight.w600,
                                    fontSize: Dimens.twelve,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  padding: Dimens.edgeInsetsSH14V15,
                                  decoration: BoxDecoration(
                                    color: AppColors.color1C1C20,
                                    borderRadius: BorderRadius.circular(
                                      Dimens.twelve,
                                    ),
                                    border: Border.all(
                                      color: AppColors.colorWhite.withValues(
                                        alpha: .06,
                                      ),
                                      width: Dimens.one,
                                    ),
                                  ),
                                  child: AppText(
                                    text:
                                        '\$150 m²',
                                    fontWeight: FontWeight.w600,
                                    fontSize: Dimens.twelve,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),

                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: CustomButton(
                      onTapButton: () {},
                      buttonTitle: TranslationKeys.submit.tr,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
