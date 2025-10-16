import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'package:Gate01/app/common/widgets/search_location_common_view.dart';
import 'package:Gate01/app/modules/auth/property_prefrence/property_preference_controller.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/common/widgets/custom_property_view.dart';
import 'package:Gate01/app/common/widgets/custom_property_select_tile.dart';
import 'package:Gate01/app/data/models/property_prefrence_model.dart';
import 'package:Gate01/app/data/models/property_type_model.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';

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
              padding: EdgeInsets.only(bottom: Dimens.twentyFour),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🏠 Looking For
                  CustomPropertyView<PropertyPreferenceModel>(
                    heading: TranslationKeys.areYouLookingTo.tr,
                    list: controller.lookingForList,
                    onTap: controller.selectLookingTo,
                  ),

                  _divider(),

                  // 📍 Location
                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Dimens.eighteen,
                      children: [
                        AppText(
                          text: TranslationKeys.preferredLocationCity.tr,
                          fontWeight: FontWeight.w600,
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

                  _divider(),

                  // 💰 Budget Range (fixed crash)
                  Obx(() {
                    final isRent =
                        controller.lookingForList
                            .firstWhereOrNull(
                              (e) => e.title.toLowerCase() == 'rent',
                            )
                            ?.isSelected ??
                        false;

                    final double min = isRent ? 500 : 30000;
                    final double max = isRent ? 10000 : 5000000;

                    final currentRange = controller.budgetRange.value;
                    double start = currentRange.start;
                    double end = currentRange.end;

                    // Clamp range to avoid RangeSlider errors
                    if (start < min) start = min;
                    if (end > max) end = max;
                    if (end < start) end = start + (max - min) * 0.1;

                    controller.budgetRange.value = RangeValues(start, end);

                    return Padding(
                      padding: Dimens.edgeInsets20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Dimens.eighteen,
                        children: [
                          AppText(
                            text: TranslationKeys.yourBudgetRange.tr,
                            fontWeight: FontWeight.w600,
                          ),
                          RangeSlider(
                            min: min,
                            max: max,
                            divisions: 100,
                            values: controller.budgetRange.value,
                            onChanged: (value) =>
                                controller.budgetRange.value = value,
                            activeColor: AppColors.colorD6FF41,
                            inactiveColor: AppColors.colorWhite.withValues(
                              alpha: 0.38,
                            ),
                          ),
                          Row(
                            spacing: Dimens.eighteen,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildRangeBox('${start.toStringAsFixed(0)} CHF'),
                              _buildRangeBox('${end.toStringAsFixed(0)} CHF'),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),

                  _divider(),

                  // 🏘 Property Types
                  Obx(() {
                    if (controller.propertyTypesList.isNotEmpty) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Dimens.eighteen,
                        children: [
                          CustomPropertyView<PropertyTypeModel>(
                            heading: TranslationKeys.typeOfProperty.tr,
                            propertyTypes: controller.propertyTypesList,
                            list: const [],
                            onTap: controller.togglePropertyTypeSelection,
                          ),
                          _divider(),
                        ],
                      );
                    }
                    return Dimens.box0;
                  }),

                  // 📏 Preferred Size Range
                  Obx(() {
                    final range = controller.sizeRange.value;
                    return Padding(
                      padding: Dimens.edgeInsets20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Dimens.eighteen,
                        children: [
                          AppText(
                            text: TranslationKeys.preferredSizeRange.tr,
                            fontWeight: FontWeight.w600,
                          ),
                          RangeSlider(
                            min: 20,
                            max: 500,
                            divisions: (500 / 20).toInt(),
                            values: range,
                            onChanged: (value) =>
                                controller.sizeRange.value = value,
                            activeColor: AppColors.colorD6FF41,
                            inactiveColor: AppColors.colorWhite.withValues(
                              alpha: 0.38,
                            ),
                          ),
                          Row(
                            spacing: Dimens.eighteen,
                            children: [
                              _buildRangeBox('${range.start.round()} m²'),
                              _buildRangeBox('${range.end.round()} m²'),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),

                  // 🚀 Submit Button
                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: CustomButton(
                      onTapButton: () {
                        controller.postPreferenceData();
                      },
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

  // --- UI Helpers ---

  Widget _divider() => Divider(
    color: AppColors.colorWhite.withValues(alpha: .06),
    thickness: Dimens.two,
  );

  Widget _buildRangeBox(String text) {
    return Expanded(
      child: Container(
        padding: Dimens.edgeInsetsSH14V15,
        decoration: BoxDecoration(
          color: AppColors.color1C1C20,
          borderRadius: BorderRadius.circular(Dimens.twelve),
          border: Border.all(
            color: AppColors.colorWhite.withValues(alpha: .06),
            width: Dimens.one,
          ),
        ),
        alignment: Alignment.center,
        child: AppText(
          text: text,
          fontWeight: FontWeight.w600,
          fontSize: Dimens.twelve,
        ),
      ),
    );
  }
}
