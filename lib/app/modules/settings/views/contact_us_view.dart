import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/common/widgets/common_success_view.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation_keys.dart';
import '../../../common/widgets/app_text_field.dart';
import '../../../data/values/assets.dart';
import '../../../data/values/styles/app_colors.dart';
import '../setting_controller.dart';

class ContactUsView extends GetView<SettingController> {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: TranslationKeys.contactUs.tr),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: Dimens.edgeInsets20,
            child: Column(
              spacing: Dimens.twentyFour,
              children: [
                AppTextField(
                  controller: controller.email,
                  maxLines: 1,
                  maxLength: 70,
                  text: TranslationKeys.emailAddress.tr,
                  prefixIcon: Padding(
                    padding: Dimens.edgeInsets14,
                    child: SvgPicture.asset(
                      Assets.sms,
                      height: Dimens.twentyFour,
                      width: Dimens.twentyFour,
                      colorFilter: ColorFilter.mode(
                        AppColors.colorA2A2A2,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                AppTextField(
                  controller: controller.subject,
                  text: TranslationKeys.subject.tr,
                  maxLength: 70,
                  maxLines: 1,
                  prefixIcon: Padding(
                    padding: Dimens.edgeInsets14,
                    child: SvgPicture.asset(
                      Assets.subject,
                      height: Dimens.twentyFour,
                      width: Dimens.twentyFour,
                      colorFilter: ColorFilter.mode(
                        AppColors.colorA2A2A2,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                AppTextField(
                  controller: controller.message,
                  text: TranslationKeys.message.tr,
                  maxLines: 4,
                  maxLength: 400,
                  prefixIcon: Padding(
                    padding: Dimens.edgeInsets14.copyWith(
                      bottom: Get.height * .078,
                    ),
                    child: SvgPicture.asset(
                      Assets.message,
                      height: Dimens.twentyFour,
                      width: Dimens.twentyFour,
                    ),
                  ),
                ),
                CustomButton(
                  onTapButton: () {
                    Get.to(
                      CommonSuccessView(
                        successSvgPath: Assets.messageSuccess,
                        title: TranslationKeys.messageSubmitSuccess.tr,
                        subtitle:
                            'Lorem ipsum dolor sit amet consectetur. Facilisis augue purus vitae eu tortor viverra. Aliquam.',
                        redirectionViewPath: '',
                      ),
                    );
                  },
                  buttonTitle: TranslationKeys.send.tr,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
