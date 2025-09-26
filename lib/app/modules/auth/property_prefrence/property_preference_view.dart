import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:Gate01/app/common/widgets/common_success_view.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/common/widgets/custom_property_view.dart';
import 'package:Gate01/app/common/widgets/custom_toggle_button.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../common/widgets/custom_property_select_tile.dart';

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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomPropertyView(
                heading: TranslationKeys.areYouLookingTo.tr,
                list: [
                  {'title': 'Buy', 'isSelected': false},
                  {
                    'title': 'Rent',
                    'image':
                        'https://cdn-icons-png.flaticon.com/512/8031/8031760.png',
                  },
                ],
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
                    AppTextField(
                      controller: TextEditingController(),
                      text: TranslationKeys.searchLocation.tr,
                      suffixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.search,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                    ),
                    Wrap(
                      spacing: Dimens.twelve,
                      runSpacing: Dimens.twelve,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      alignment: WrapAlignment.start,
                      runAlignment: WrapAlignment.start,
                      children: [
                        CustomPropertySelectTile(
                          title: 'Pembroke Pines',
                          isFromLocation: true,
                          onRemove: (id) {},
                        ),
                        CustomPropertySelectTile(
                          title: 'Toledo',
                          isFromLocation: true,
                          onRemove: (id) {},
                        ),
                        CustomPropertySelectTile(
                          title: 'Naperville',
                          isFromLocation: true,
                          onRemove: (id) {},
                        ),
                        CustomPropertySelectTile(
                          title: 'Austin',
                          isFromLocation: true,
                          onRemove: (id) {},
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
              CustomPropertyView(
                heading: TranslationKeys.typeOfProperty.tr,
                list: [
                  {'title': 'Apartment'},
                  {'title': 'House'},
                  {'title': 'Villa'},
                  {'title': 'Studio'},
                  {'title': 'Townhouse'},
                  {'title': 'Commercial'},
                  {'title': 'Land'},
                ],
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
                      text: TranslationKeys.preferredSizeRange.tr,
                      fontWeight: FontWeight.w600,
                      maxLines: 1,
                    ),
                    CustomToggleButton(
                      isSqftSelected: true,
                      onToggle: (value) {},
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
                              text: '\$120 sqft',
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
                              text: '\$150 sqft',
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

              Padding(
                padding: Dimens.edgeInsets20,
                child: CustomButton(
                  onTapButton: () {
                    Get.to(()=>
                      CommonSuccessView(
                        successSvgPath: Assets.profileCompleted,
                        title: TranslationKeys.profileCompleted.tr,
                        subtitle:
                            TranslationKeys.youCanStartExploringProperties.tr,
                        redirectionViewPath: Routes.dashBoardView,
                      ),
                    );
                  },
                  buttonTitle: TranslationKeys.submit.tr,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
