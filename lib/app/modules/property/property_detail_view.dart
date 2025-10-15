import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/modules/property/property_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'
    show GoogleMap, CameraPosition;

import '../../data/values/assets.dart';
import '../../data/values/location_services/location_services.dart';

class PropertyDetailView extends StatelessWidget {
  const PropertyDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<PropertyDetailController>(
        id: 'detail_view',
        builder: (controller) {
          return SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: controller.propertyDetailData == null
                  ? Dimens.box0
                  : Column(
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
                                    controller
                                            .propertyDetailData
                                            ?.images
                                            ?.isEmpty ==
                                        true
                                    ? ''
                                    : '${ApiEndPoints.propertyImageBaseUrl}${controller.propertyDetailData?.images?.first}',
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                            onTap: () {},
                                            child: SvgPicture.asset(
                                              Assets.postShare,
                                              height: Dimens.fortyOne,
                                              width: Dimens.fortyOne,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              controller.likeDislikePost();
                                            },
                                            child: SvgPicture.asset(
                                              controller
                                                          .propertyDetailData
                                                          ?.isLiked ==
                                                      1
                                                  ? Assets.postLiked
                                                  : Assets.postUnLiked,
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
                              if (controller.propertyDetailData?.images !=
                                      null &&
                                  controller
                                          .propertyDetailData
                                          ?.images
                                          ?.isNotEmpty ==
                                      true)
                                buildImageGallery(
                                  imageUrls: controller
                                      .propertyDetailData!
                                      .images!
                                      .map(
                                        (e) =>
                                            "${ApiEndPoints.propertyImageBaseUrl}$e",
                                      )
                                      .toList(),
                                ),
                              Dimens.boxH20,
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: Dimens.eight,
                                children: [
                                  Expanded(
                                    child: AppText(
                                      text:
                                          controller
                                              .propertyDetailData
                                              ?.title ??
                                          '',
                                      fontWeight: FontWeight.w700,
                                      height: 1.1,
                                      fontSize: Dimens.twentyTwo,
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  Container(
                                    padding: Dimens.edgeInsets6,
                                    decoration: BoxDecoration(
                                      color: AppColors.colorD6FF41.withValues(
                                        alpha: .28,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Dimens.six,
                                      ),
                                    ),
                                    child: AppText(
                                      text:
                                          controller
                                              .propertyDetailData
                                              ?.price ??
                                          '',
                                      fontWeight: FontWeight.w700,
                                      fontSize: Dimens.eighteen,
                                      color: AppColors.colorD6FF41,
                                      maxLines: 1,
                                    ),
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
                                    text:
                                        controller
                                            .propertyDetailData
                                            ?.location ??
                                        '',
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
                                    controller
                                        .propertyDetailData
                                        ?.description ??
                                    '',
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
                                children:
                                    controller.propertyDetailData?.detail !=
                                        null
                                    ? controller.propertyDetailData!.detail!
                                          .map(
                                            (e) => propertyItemTile(
                                              title: e.name ?? '',
                                              subTitle: e.value ?? '',
                                            ),
                                          )
                                          .toList()
                                    : [],
                              ),
                              Dimens.boxH32,
                              GetBuilder<PropertyDetailController>(
                                id: 'map_view',
                                builder: (propertyController) {
                                  return Container(
                                    height: Dimens.oneHundredSeventy,
                                    width: Get.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        Dimens.ten,
                                      ),
                                      border: Border.all(
                                        color: AppColors.colorWhite.withValues(
                                          alpha: .24,
                                        ),
                                        width: Dimens.one,
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        Dimens.ten,
                                      ),
                                      child: GoogleMap(
                                        initialCameraPosition: CameraPosition(
                                          target:
                                              propertyController.propertyLatLng,
                                          zoom: Dimens.eleven,
                                        ),
                                        onMapCreated: (googleController) {
                                          propertyController.onMapCreated(
                                            controller: googleController,
                                          );
                                        },
                                        markers: propertyController.mapMarkers,
                                        zoomControlsEnabled: true,
                                        myLocationEnabled: false,
                                        myLocationButtonEnabled: false,
                                        style: LocationServices.instance
                                            .mapStyleJson(),
                                      ),
                                    ),
                                  );
                                },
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
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        spacing: Dimens.twentyFour,
                                        children: [
                                          sellerDetailTile(
                                            title: TranslationKeys.name.tr,
                                            subTitle:
                                                controller
                                                    .propertyDetailData
                                                    ?.name ??
                                                '',
                                          ),
                                          sellerDetailTile(
                                            title: TranslationKeys
                                                .contactNumber
                                                .tr,
                                            subTitle:
                                                controller
                                                    .propertyDetailData
                                                    ?.phoneNumber ??
                                                '',
                                          ),
                                        ],
                                      ),
                                    ),
                                    // sellerDetailTile(
                                    //   title: TranslationKeys.email.tr,
                                    //   subTitle: 'cameron.w@gmail.com',
                                    // ),
                                    sellerDetailTile(
                                      title: TranslationKeys.address.tr,
                                      subTitle:
                                          controller
                                              .propertyDetailData
                                              ?.userAddress ??
                                          '',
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
        SizedBox(
          width: Get.width * .37,
          child: AppText(
            text: subTitle,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.start,
            maxLines: 4,
          ),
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
          Flexible(
            child: AppText(
              text: subTitle,
              fontWeight: FontWeight.w600,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
