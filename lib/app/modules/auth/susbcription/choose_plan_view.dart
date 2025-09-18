import 'package:flutter/material.dart';
import 'package:gate_01/app/common/internationalization/translation_keys.dart';
import 'package:gate_01/app/common/widgets/common_subscription_tile.dart';
import 'package:gate_01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:gate_01/app/common/widgets/custom_button.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';
import 'package:gate_01/app/routes/app_pages.dart';
import 'package:get/get.dart';

class ChoosePlanView extends StatelessWidget {
  const ChoosePlanView({super.key});

  @override
  Widget build(BuildContext context) {
    bool isFromSetting = Get.arguments != null && Get.arguments is bool
        ? Get.arguments
        : false;
    return Scaffold(
      appBar: CustomAppbarWidget(title: TranslationKeys.choosePlan.tr),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: Dimens.edgeInsets24,
            child: Column(
              spacing: Dimens.twentyFour,
              children: [
                CommonSubscriptionTile(
                  isSelected: false,
                  price: '1.5',
                  priceType: 'CHF',
                  duration: '/Month',
                  subTitle:
                      'Explore listings, filter results, and connect directly with landlords. Stay notified when properties match your preferences.',
                ),
                CommonSubscriptionTile(
                  isSelected: true,
                  price: '7',
                  priceType: 'CHF',
                  duration: '/6 Months',
                  discount: '23% Discount',
                  isPopular: true,
                  subTitle:
                      'Full access for 6 months. Discover new listings faster and get alerts for your saved preferences.',
                ),
                CommonSubscriptionTile(
                  isSelected: false,
                  price: '12',
                  priceType: 'CHF',
                  discount: '33% Discount',
                  isPopular: false,
                  duration: '/12 Months',
                  subTitle:
                      'Unlock a full year of unlimited property access, instant notifications, and landlord contact tools.',
                ),
                Dimens.boxHeight(Get.height * .03),
                CustomButton(
                  onTapButton: () {
                    if (isFromSetting) {
                      Get.back();
                    } else {
                      Get.toNamed(Routes.paymentMethodView);
                    }
                  },
                  buttonTitle: isFromSetting
                      ? TranslationKeys.save.tr
                      : TranslationKeys.buy.tr,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
