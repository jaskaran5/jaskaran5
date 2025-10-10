import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation_keys.dart';
import '../../../common/widgets/app_text.dart';
import '../../../common/widgets/app_text_field.dart';
import '../../../common/widgets/custom_button.dart';
import '../../../common/widgets/custom_property_select_tile.dart';
import '../../../common/widgets/custom_toggle_button.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/styles/app_colors.dart';
import '../../../data/values/styles/dimens.dart';

class FilterView extends StatelessWidget {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(
        title: TranslationKeys.filter.tr,
        actions: [
          Container(
            padding: Dimens.edgeInsets6,
            decoration: BoxDecoration(
              color: AppColors.colorWhite.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(Dimens.six),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Dimens.two,
              children: [
                AppText(
                  text: TranslationKeys.reset.tr,
                  maxLines: 1,
                  textAlign: TextAlign.start,
                  fontWeight: FontWeight.w500,
                  fontSize: Dimens.twelve,
                  color: AppColors.colorWhite.withValues(alpha: .6),
                ),
                Icon(
                  Icons.close,
                  size: Dimens.fourteen,
                  color: AppColors.colorWhite.withValues(alpha: .6),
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
              // CustomPropertyView(
              //   heading: TranslationKeys.areYouLookingTo.tr,
              //   onTap: (selectedData) {
              //
              //   },
              //   list: ,
              // ),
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
                          showImage: false,
                        ),
                        CustomPropertySelectTile(
                          title: 'Toledo',
                          isFromLocation: true,
                          showImage: false,
                          onRemove: (id) {},
                        ),
                        CustomPropertySelectTile(
                          title: 'Naperville',
                          isFromLocation: true,
                          showImage: false,
                          onRemove: (id) {},
                        ),
                        CustomPropertySelectTile(
                          title: 'Austin',
                          isFromLocation: true,
                          onRemove: (id) {},
                          showImage: false,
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
              // Divider(
              //   color: AppColors.colorWhite.withValues(alpha: .06),
              //   thickness: Dimens.two,
              // ),
              // CustomPropertyView(
              //   onTap: (selectedData) {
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
                    Get.back();
                  },
                  buttonTitle: TranslationKeys.search.tr,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
