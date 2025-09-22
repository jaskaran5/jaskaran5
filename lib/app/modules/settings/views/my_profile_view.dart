import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../common/widgets/custom_cache_network_image.dart';

class MyProfileView extends StatelessWidget {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: Dimens.edgeInsets20,
            child: Column(
              spacing: Dimens.twenty,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Padding(
                      padding: Dimens.edgeInsets0.copyWith(
                        top: Dimens.twentyFour,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Center(
                            child: Container(
                              height: Dimens.ninety,
                              width: Dimens.ninety,
                              padding: Dimens.edgeInsets3,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.colorD6FF41,
                                  width: Dimens.one,
                                ),
                              ),
                              child: CustomCacheNetworkImage(
                                img:
                                    'https://media.istockphoto.com/id/879740942/photo/close-up-of-confident-male-teenage-student.jpg?s=612x612&w=0&k=20&c=LFvwwzGPjFKqOP-0NZwnimAsFZKzKkscyrj1-vluWJ8=',
                                size: Dimens.eighty + Dimens.four,
                                imageRadius: Dimens.eighty + Dimens.four,
                              ),
                            ),
                          ),
                          Dimens.boxH16,
                          AppText(
                            text: 'Cameron Williamson',
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                          ),
                          Dimens.boxH4,

                          AppText(
                            text: 'nathan.roberts@example.com',
                            fontSize: Dimens.twelve,
                            maxLines: 1,
                            color: AppColors.colorWhite.withValues(alpha: .6),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: SvgPicture.asset(Assets.back),
                      ),
                    ),
                  ],
                ),
                Dimens.boxH10,
                Container(
                  padding: Dimens.edgeInsets16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimens.eighteen),
                    color: AppColors.color1C1C20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: Dimens.fourteen,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: TranslationKeys.aboutMe.tr,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                        maxLines: 1,
                      ),
                      AppText(
                        text:
                            'Lorem ipsum dolor sit amet consectetur. Dis sit morbi pellentesque elit varius aenean curabitur. Ac hendrerit id eu enim. Tortor morbi dolor maecenas tincidunt ullamcorper. Eget in nibh cursus mi nec ac et turpis. ',
                        fontWeight: FontWeight.w500,
                        fontSize: Dimens.twelve,
                        color: AppColors.colorE3E3E3.withValues(alpha: .5),
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: Dimens.edgeInsets16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimens.eighteen),
                    color: AppColors.color1C1C20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: Dimens.twentyFour,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      item(
                        assetName: Assets.call,
                        title: TranslationKeys.phoneNumber.tr,
                        subTitle: '+1 9876543210',
                      ),
                      item(
                        assetName: Assets.location,
                        title: TranslationKeys.homeAddress.tr,
                        subTitle:
                            '4517 Washington Ave. Manchester, Kentucky 39495',
                      ),
                      item(
                        assetName: Assets.gender,
                        title: TranslationKeys.gender.tr,
                        subTitle: 'Male',
                      ),
                    ],
                  ),
                ),
                Dimens.box0,
                CustomButton(
                  onTapButton: () {
                    Get.toNamed(Routes.createProfileView, arguments: true);
                  },
                  buttonTitle: TranslationKeys.editProfile.tr,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row item({
    required String assetName,
    required String title,
    required String subTitle,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: Dimens.twelve,
      children: [
        SvgPicture.asset(
          assetName,
          height: Dimens.twentyFour,
          width: Dimens.twentyFour,
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Dimens.three,
            children: [
              AppText(
                text: title,
                textAlign: TextAlign.start,
                maxLines: 1,
                fontSize: Dimens.twelve,
                color: AppColors.colorE4E4E4,
              ),
              AppText(
                text: subTitle,
                textAlign: TextAlign.start,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
