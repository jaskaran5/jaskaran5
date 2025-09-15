import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gate_01/app/common/widgets/app_text_field.dart';
import 'package:gate_01/app/common/widgets/common_success_view.dart';
import 'package:gate_01/app/common/widgets/custom_button.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';
import 'package:gate_01/app/modules/auth/forgot_password/forgot_password_controller.dart';
import 'package:gate_01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../../common/internationalization/translation_keys.dart';
import '../../../../common/widgets/custom_app_bar_widget.dart';
import '../../../../data/values/assets.dart';

class CreatePasswordView extends GetView<ForgotPasswordController> {
  const CreatePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: TranslationKeys.createPassword.tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: Dimens.edgeInsets24.copyWith(top: Dimens.forty),
          child: Column(
            spacing: Dimens.twentyFour,
            children: [
              Obx(() {
                return AppTextField(
                  controller: controller.newPassword,
                  text: TranslationKeys.newPassword.tr,
                  isObscure: controller.showPass.value,
                  prefixIcon: Padding(
                    padding: Dimens.edgeInsets14,
                    child: SvgPicture.asset(
                      Assets.lock,
                      height: Dimens.twentyFour,
                      width: Dimens.twentyFour,
                    ),
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      controller.showPass.value = !controller.showPass.value;
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets14,
                      child: SvgPicture.asset(
                        controller.showPass.value
                            ? Assets.eye
                            : Assets.eyeSlash,
                        height: Dimens.twentyFour,
                        width: Dimens.twentyFour,
                      ),
                    ),
                  ),
                );
              }),
              Obx(() {
                return AppTextField(
                  controller: controller.confirmPassword,
                  text: TranslationKeys.confirmPassword.tr,
                  isObscure: controller.showConfirmPass.value,
                  prefixIcon: Padding(
                    padding: Dimens.edgeInsets14,
                    child: SvgPicture.asset(
                      Assets.lock,
                      height: Dimens.twentyFour,
                      width: Dimens.twentyFour,
                    ),
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      controller.showConfirmPass.value =
                          !controller.showConfirmPass.value;
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets14,
                      child: SvgPicture.asset(
                        controller.showConfirmPass.value
                            ? Assets.eye
                            : Assets.eyeSlash,
                        height: Dimens.twentyFour,
                        width: Dimens.twentyFour,
                      ),
                    ),
                  ),
                );
              }),
              CustomButton(
                onTapButton: () {
                  Get.to(
                    CommonSuccessView(
                      successSvgPath: Assets.privacySuccess,
                      title: TranslationKeys.passwordChanged.tr,
                      subtitle: TranslationKeys.yourPasswordIsSuccess.tr,
                      redirectionViewPath: Routes.loginView,
                    ),
                  );
                },
                buttonTitle: TranslationKeys.submit.tr,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
