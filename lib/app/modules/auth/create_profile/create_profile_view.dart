import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:Gate01/app/common/widgets/common_phone_field.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/common/widgets/custom_drop_down.dart';
import 'package:Gate01/app/common/widgets/search_location_common_view.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/modules/auth/create_profile/create_profile_controller.dart';
import 'package:get/get.dart';

class CreateProfileView extends GetView<CreateProfileController> {
  const CreateProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isFromEdit = Get.arguments != null && Get.arguments is bool
        ? Get.arguments
        : false;
    return Scaffold(
      appBar: CustomAppbarWidget(
        titlePadding: isFromEdit
            ? Dimens.edgeInsets0.copyWith(left: Dimens.thirty)
            : null,
        title: isFromEdit
            ? TranslationKeys.editProfile.tr
            : TranslationKeys.completeProfile.tr,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: Dimens.edgeInsets24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  Assets.uploadProfile,
                  alignment: Alignment.center,
                  height: Dimens.hundredFourteen,
                  width: Dimens.hundredFourteen,
                ),
                Dimens.boxH10,
                AppText(
                  text: TranslationKeys.uploadImage.tr,
                  fontWeight: FontWeight.w500,
                  color: AppColors.colorD6FF41,
                ),
                Dimens.boxH28,
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Dimens.twentyFour,
                  children: [
                    AppTextField(
                      controller: controller.firstName,
                      maxLength: 20,
                      text: TranslationKeys.firstName.tr,
                      textInputFormatter: [
                        FilteringTextInputFormatter(
                          RegExp(r'[a-zA-Z]'),
                          allow: true,
                        ),
                      ],
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.user,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                    ),
                    AppTextField(
                      controller: controller.lastName,
                      text: TranslationKeys.lastName.tr,
                      maxLength: 20,
                      textInputFormatter: [
                        FilteringTextInputFormatter(
                          RegExp(r'[a-zA-Z]'),
                          allow: true,
                        ),
                      ],
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.user,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                    ),
                    CommonPhoneFields(
                      onCountryCodeChange: (selectedCountry) {},
                      selectedCountry: controller.selectedCountry,
                      phoneNumberController: controller.mobileNumber,
                    ),
                    SearchLocationCommonField(
                      controller: controller.location,
                      hintText: TranslationKeys.location.tr,
                      onSelect: (locationModel) {
                        controller.location.text =
                            locationModel?.fullAddress ?? '';
                      },
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.location,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: Dimens.edgeInsets14,
                        child: SvgPicture.asset(
                          Assets.gps,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                    ),
                    Obx(() {
                      return CustomDropDown<String>(
                        selectedItem: controller.selectedGender.value,
                        title: TranslationKeys.gender.tr,
                        prefix: Padding(
                          padding: Dimens.edgeInsets14,
                          child: SvgPicture.asset(Assets.gender),
                        ),
                        onChanged: (value) {
                          if (value != null) {
                            controller.selectedGender.value = value;
                          }
                        },
                        items: ['Male', 'Female'],
                        itemBuilder: (context, item, isDisabled, isSelected) =>
                            Padding(
                              padding: Dimens.edgeInsets14,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                children: [
                                  AppText(
                                    text: item,
                                    maxLines: 1,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SvgPicture.asset(
                                    isSelected
                                        ? Assets.seletedRadio
                                        : Assets.unSelectedRadio,
                                    height: Dimens.fifteen,
                                    width: Dimens.fifteen,
                                  ),
                                ],
                              ),
                            ),
                      );
                    }),
                    AppTextField(
                      controller: controller.aboutMe,
                      text: TranslationKeys.aboutMe.tr,
                      maxLines: 3,
                      maxLength: 250,
                      textInputFormatter: [
                        FilteringTextInputFormatter(
                          RegExp(r'[a-zA-Z ]'),
                          allow: true,
                        ),
                      ],
                      prefixIcon: Padding(
                        padding: Dimens.edgeInsets14.copyWith(
                          bottom: Get.height * .07,
                        ),
                        child: SvgPicture.asset(
                          Assets.user,
                          height: Dimens.twentyFour,
                          width: Dimens.twentyFour,
                        ),
                      ),
                    ),
                    CustomButton(
                      onTapButton: () {
                        controller.profileValidator(isFromEdit: isFromEdit);
                        // if (isFromEdit) {
                        //   Get.close(2);
                        // } else {
                        //   Get.toNamed(Routes.choosePlanView);
                        // }
                      },
                      buttonTitle: isFromEdit
                          ? TranslationKeys.update.tr
                          : TranslationKeys.continueWord.tr,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
