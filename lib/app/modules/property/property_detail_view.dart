import 'package:Gate01/app/modules/property/property_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

import '../../data/values/assets.dart';

class PropertyDetailView extends StatelessWidget {
  const PropertyDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<PropertyDetailController>(
        builder: (controller) {
          return SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(Dimens.twenty),
                      bottomRight: Radius.circular(Dimens.twenty),
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        CustomCacheNetworkImage(
                          img:
                              'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                          size: Get.height * .4,
                          width: Get.width,
                          fit: BoxFit.cover,
                          imageBorderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(Dimens.twenty),
                            bottomRight: Radius.circular(Dimens.twenty),
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: Dimens.edgeInsets20,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: SvgPicture.asset(
                                    Assets.lightBack,
                                    height: Dimens.fortyOne,
                                    width: Dimens.fortyOne,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  spacing: Dimens.eight,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: SvgPicture.asset(
                                        Assets.postShare,
                                        height: Dimens.fortyOne,
                                        width: Dimens.fortyOne,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: SvgPicture.asset(
                                        Assets.postUnLiked,
                                        height: Dimens.fortyOne,
                                        width: Dimens.fortyOne,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildImageGallery(
                          imageUrls: [
                            'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                            'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                            'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                            'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                          ],
                        ),
                        Dimens.boxH20,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: AppText(
                                text: 'Duplex apartment ',
                                fontWeight: FontWeight.w700,

                                fontSize: Dimens.twentyFour,
                                textAlign: TextAlign.start,
                                maxLines: 1,
                              ),
                            ),
                            AppText(
                              text: '\$5,362',
                              fontWeight: FontWeight.w700,
                              fontSize: Dimens.eighteen,
                              color: AppColors.colorD6FF41,
                              maxLines: 1,
                            ),
                          ],
                        ),
                        Dimens.boxH8,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: Dimens.three,
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: AppColors.colorB6B6B6,
                              size: Dimens.sixteen,
                            ),
                            AppText(
                              text: 'Street Gistieng  no 12',
                              fontWeight: FontWeight.w500,
                              color: AppColors.colorB6B6B6,
                              textAlign: TextAlign.start,
                              maxLines: 1,
                            ),
                          ],
                        ),
                        Dimens.boxH20,
                        AppText(
                          text:
                              'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text',
                          textAlign: TextAlign.start,
                          color: AppColors.color999999,
                        ),
                        Dimens.boxH32,
                        GridView(
                          padding: Dimens.edgeInsets0,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: Dimens.fourteen,
                                mainAxisSpacing: Dimens.fourteen,
                                childAspectRatio:
                                    Dimens.oneHundredSixty /
                                    Dimens.seventyEight,
                              ),
                          children: [
                            propertyItemTile(title: 'cvbcg', subTitle: 'vfdg'),
                          ],
                        ),
                        Dimens.boxH32,
                        CustomCacheNetworkImage(
                          img:
                              'https://media.istockphoto.com/id/1139140649/vector/navigation-map-screen.jpg?s=612x612&w=0&k=20&c=xTOS-n0BjJj8GcA6bBQ8ltwdqh2sdPjXQPROY5na2Yw=',
                          size: Dimens.oneHundredSeventy,
                          width: Get.width,
                          imageRadius: Dimens.ten,
                          imageBorder: Border.all(
                            color: AppColors.colorWhite.withValues(alpha: .24),
                            width: Dimens.one,
                          ),
                        ),
                        Dimens.boxH32,

                        AppText(
                          text: TranslationKeys.sellerDetail.tr,
                          fontWeight: FontWeight.w600,
                          fontSize: Dimens.sixteen,
                          maxLines: 1,
                          textAlign: TextAlign.start,
                        ),
                        Dimens.boxH8,
                        Container(
                          padding: Dimens.edgeInsets12,
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: AppColors.color1C1C20,
                            borderRadius: BorderRadius.circular(
                              Dimens.eighteen,
                            ),
                            border: Border.all(
                              color: AppColors.color313136,
                              width: Dimens.one,
                            ),
                          ),
                          child: Column(
                            spacing: Dimens.twentyFour,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                spacing: Dimens.twentyFour,
                                children: [
                                  sellerDetailTile(
                                    title: 'Name',
                                    subTitle: 'Cameron Williamson',
                                  ),
                                  sellerDetailTile(
                                    title: 'Contact Number',
                                    subTitle: '+1 9876543210',
                                  ),
                                ],
                              ),
                              sellerDetailTile(
                                title: 'Email',
                                subTitle: 'cameron.w@gmail.com',
                              ),
                              sellerDetailTile(
                                title: 'Address',
                                subTitle:
                                    '4140 Parker Rd. Allentown, New Mexico 31134',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// custom list view for the ui .
  Widget buildImageGallery({
    required List<String> imageUrls,
    int maxVisible = 3,
  }) {
    return SizedBox(
      height: Dimens.seventy,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imageUrls.length > maxVisible
            ? maxVisible + 1
            : imageUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: Dimens.edgeInsets0.copyWith(
              right: imageUrls.length == imageUrls.length - 1
                  ? Dimens.zero
                  : Dimens.seventeen,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimens.ten),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomCacheNetworkImage(
                    img: imageUrls[index],
                    size: Dimens.sixtyFour + Dimens.three,
                    imageRadius: Dimens.ten,
                    fit: BoxFit.cover,
                  ),
                  if (index == 3)
                    Container(
                      height: Dimens.sixtyFour + Dimens.three,
                      width: Dimens.sixtyFour + Dimens.three,
                      color: Colors.black.withValues(alpha: 0.6),
                      alignment: Alignment.center,
                      child: AppText(
                        text: '+${imageUrls.length - maxVisible}',
                        fontSize: Dimens.twentyTwo,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// used as a tile.
  Column sellerDetailTile({required String title, required String subTitle}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Dimens.four,
      children: [
        AppText(
          text: title,
          fontSize: Dimens.twelve,
          color: AppColors.colorAEB4BE,
          textAlign: TextAlign.start,
          maxLines: 1,
        ),
        AppText(
          text: subTitle,
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.start,
        ),
      ],
    );
  }

  /// used for the items in property.
  Widget propertyItemTile({required String title, required String subTitle}) {
    return Container(
      padding: Dimens.edgeInsets18,
      decoration: BoxDecoration(
        color: AppColors.color1C1C20,
        borderRadius: BorderRadius.circular(Dimens.eighteen),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: Dimens.ten,
        children: [
          AppText(
            text: title,

            color: AppColors.color8C8C8C,
            fontSize: Dimens.ten,
            fontWeight: FontWeight.w500,
          ),
          AppText(text: subTitle, fontWeight: FontWeight.w600),
        ],
      ),
    );
  }
}
