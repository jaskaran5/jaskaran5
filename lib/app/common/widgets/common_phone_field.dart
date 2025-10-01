import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../data/values/assets.dart';
import '../../data/values/internationalization/translation_keys.dart';
import '../../data/values/styles/dimens.dart';
import 'app_text.dart';
import 'app_text_field.dart';
import 'countries_list.dart';

class CommonPhoneFields extends StatelessWidget {
  final Function(Country? selectedCountry) onCountryCodeChange;
  final TextEditingController phoneNumberController;
  final Country selectedCountry;
  final bool fromEdit;

  const CommonPhoneFields({
    super.key,
    required this.onCountryCodeChange,
    required this.selectedCountry,
    required this.phoneNumberController,
    this.fromEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      isReadOnly: fromEdit,
      prefixIcon: InkWell(
        onTap: () async {
          if (fromEdit == false) {
            // var country = await Utils.appBottomSheet<Country>(
            //     widget: CommonCountryPickerBottomSheet());
            // onCountryCodeChange(country);
          }
        },
        child: Padding(
          padding: Dimens.edgeInsets0.copyWith(left: Dimens.fourteen),
          child: IntrinsicHeight(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              spacing: Dimens.six,
              children: [
                SizedBox(
                  height: Dimens.twentyFour,
                  width: Dimens.twentyFour,
                  child: AppText(
                    text: selectedCountry.flag ?? '',
                    fontSize: Dimens.twentyFour,
                  ),
                ),
                AppText(
                  text: selectedCountry.dialCode ?? "",
                  maxLines: 1,
                  fontWeight: FontWeight.w500,
                ),
                SvgPicture.asset(
                  Assets.arrowDown,
                  height: Dimens.twentyFour,
                  width: Dimens.twentyFour,
                ),

                Padding(
                  padding: Dimens.edgeInsets8,
                  child: VerticalDivider(
                    color: AppColors.colorWhite,
                    width: Dimens.one,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      inputType: TextInputType.phone,
      controller: phoneNumberController,
      maxLines: 1,
      maxLength: selectedCountry.maxLength,
      text: TranslationKeys.mobileNumber.tr,
    );
  }
}
