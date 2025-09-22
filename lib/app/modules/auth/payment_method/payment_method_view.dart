import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/modules/auth/payment_method/payment_method_controller.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

class PaymentMethodView extends GetView<PaymentMethodController> {
  const PaymentMethodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: TranslationKeys.paymentMethod.tr),
      body: SafeArea(
        child: Padding(
          padding: Dimens.edgeInsets24,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: Dimens.twentyFour,
                    children: [
                      AppTextField(
                        controller: controller.cardNumber,
                        text: TranslationKeys.cardNumber.tr,
                        inputType: TextInputType.number,
                      ),
                      AppTextField(
                        controller: controller.cvv,
                        text: TranslationKeys.cvv.tr,
                        inputType: TextInputType.number,
                      ),
                      AppTextField(
                        controller: controller.expiryDate,
                        text: TranslationKeys.expiryDate.tr,
                        isReadOnly: true,
                      ),
                    ],
                  ),
                ),
              ),
              CustomButton(
                onTapButton: () {
                  Get.toNamed(Routes.propertyPreferenceView);
                },
                buttonTitle: TranslationKeys.save.tr,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
