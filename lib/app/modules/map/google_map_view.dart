import 'package:Gate01/app/data/values/location_services/location_services.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_map_view_tile.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../common/widgets/app_text.dart';
import '../../common/widgets/app_text_field.dart';
import '../../common/widgets/custom_cache_network_image.dart';
import '../../data/api_helper/api_end_points.dart';
import '../../data/values/assets.dart';
import '../../data/values/constants.dart';
import '../../data/values/internationalization/translation_keys.dart';
import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';
import '../../routes/app_pages.dart';

class GoogleMapView extends StatelessWidget {
  GoogleMapView({super.key});

  final dashBoardController = Get.find<DashBoardController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbarWidget(
        titleWidget: Obx(() {
          return Row(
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
                          dashBoardController.profileData.value?.userProfile !=
                              null
                          ? '${ApiEndPoints.imageBaseUrl}${dashBoardController.profileData.value?.userProfile ?? ''}'
                          : '',
                      size: Dimens.fortyEight,
                      imageRadius: Dimens.eight,
                      userName:
                          dashBoardController.profileData.value?.firstName ??
                          '',
                    ),
                    Flexible(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: Dimens.eight,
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
                                  text:
                                      dashBoardController
                                          .profileData
                                          .value
                                          ?.firstName
                                          ?.capitalizeFirst ??
                                      "",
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
                            text:
                                dashBoardController
                                    .currentAddress
                                    .value
                                    .isNotEmpty
                                ? dashBoardController.currentAddress.value
                                : dashBoardController
                                          .profileData
                                          .value
                                          ?.address ??
                                      '',
                            fontSize: Dimens.twelve,
                            color: AppColors.colorWhite.withValues(alpha: .6),
                            textAlign: TextAlign.start,
                            maxLines: 2,
                          ),
                        ],
                      ),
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
          );
        }),
      ),
      body: PopScope(
        canPop: false,
        child: SafeArea(
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              GetBuilder<DashBoardController>(
                id: 'mapView',
                builder: (logic) {
                  return GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target:
                          dashBoardController.currentLatLong ??
                          LatLng(
                            double.tryParse(
                                  dashBoardController
                                          .profileData
                                          .value
                                          ?.latitude ??
                                      '0.0',
                                ) ??
                                0.0,
                            double.tryParse(
                                  dashBoardController
                                          .profileData
                                          .value
                                          ?.longitude ??
                                      '0.0',
                                ) ??
                                0.0,
                          ),
                      zoom: Dimens.eleven,
                    ),
                    onMapCreated: (controller) {
                      dashBoardController.update(['mapView']);
                    },
                    style: LocationServices.instance.mapStyleJson(),
                    markers: dashBoardController.markers,
                    zoomControlsEnabled: false,
                  );
                },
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
                        ),
                        child: Padding(
                          padding: Dimens.edgeInsets12,
                          child: SvgPicture.asset(Assets.filter),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Obx(() {
                if (dashBoardController.selectedMapId.value.isEmpty) {
                  return Dimens.box0;
                }
                return Padding(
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
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
