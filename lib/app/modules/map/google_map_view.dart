import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_map_view_tile.dart';
import 'package:get/get.dart';

import '../../common/widgets/app_text.dart';
import '../../common/widgets/app_text_field.dart';
import '../../common/widgets/custom_cache_network_image.dart';
import '../../data/values/assets.dart';
import '../../data/values/constants.dart';
import '../../data/values/internationalization/translation_keys.dart';
import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';
import '../../routes/app_pages.dart';

class GoogleMapView extends StatelessWidget {
  const GoogleMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbarWidget(
        titleWidget: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: Dimens.twelve,
                children: [
                  CustomCacheNetworkImage(
                    img:
                        'https://previews.123rf.com/images/gekaskr/gekaskr1206/gekaskr120600047/13903877-cute-little-girl-smiling-in-a-park-close-up.jpg',
                    size: Dimens.fortyEight,
                    imageRadius: Dimens.eight,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Dimens.eleven,
                    children: [
                      RichText(
                        maxLines: 2,
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text: "${TranslationKeys.hello.tr},",
                          style: TextStyle(
                            color: AppColors.colorA4A4A4,
                            fontFamily: Constants.primaryFontFamily,
                            fontSize: Dimens.sixteen,
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(
                              text: "Caren!",
                              style: TextStyle(
                                fontFamily: Constants.primaryFontFamily,
                                fontSize: Dimens.sixteen,
                                fontWeight: FontWeight.w600,
                                color: AppColors.colorWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppText(
                        text: '6391 Elgin St. Celina, Delaware',
                        fontSize: Dimens.twelve,
                        color: AppColors.colorWhite.withValues(alpha: .6),
                        maxLines: 1,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.notificationView);
              },
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(Dimens.thirtyFive),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.colorWhite.withValues(alpha: .2),
                      blurRadius: Dimens.twentyThree,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),

                child: SvgPicture.asset(
                  Assets.notification,
                  height: Dimens.forty,
                  width: Dimens.forty,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CustomCacheNetworkImage(
              img:
                  'https://play-lh.googleusercontent.com/Uyk74ODulCSDCFdYfFx2TxVnC6uVhcAE3xL0BZI_LB1A9PNCg-ES23zFU6NrPP9aog',
              size: Get.height, // or pass a fixed value like 800
              imageRadius: 0,
              fit: BoxFit.cover,
            ),

            Positioned(
              top: Dimens.twenty,
              left: Dimens.twenty,
              right: Dimens.twenty,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: Dimens.ten,
                children: [
                  AppTextField(
                    controller: TextEditingController(),
                    width: Get.width * 0.7,
                    prefixIcon: Padding(
                      padding: Dimens.edgeInsets14,
                      child: SvgPicture.asset(Assets.search),
                    ),
                    text: TranslationKeys.searchProperty.tr,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.filterView);
                    },
                    child: Container(
                      height: Dimens.fifty,
                      width: Dimens.fifty,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.colorD6FF41,
                        borderRadius: BorderRadius.circular(Dimens.twelve),
                        // boxShadow: [
                        //   BoxShadow(
                        //     color: AppColors.colorD6FF41.withValues(alpha: .24),
                        //     blurRadius: Dimens.twelve,
                        //     offset: Offset(0, 4),
                        //   ),
                        //   BoxShadow(
                        //     color: AppColors.colorWhite.withValues(alpha: .38),
                        //     blurRadius: Dimens.six,
                        //     offset: Offset(0, -4),
                        //   ),
                        // ],
                      ),
                      child: SvgPicture.asset(Assets.filter),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: Dimens.edgeInsets20.copyWith(bottom: Dimens.ninety),
              child: InkWell(
                onTap: () {
                  debugPrint('Content tap');
                  FocusScope.of(context).unfocus(); // Dismiss keyboard
                },
                child: CustomMapViewTile(
                  image:
                      'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                  title: 'The east apartment',
                  subTitle: '4517 Washington Ave. Manchester',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
