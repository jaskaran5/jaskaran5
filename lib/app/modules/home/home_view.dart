import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:Gate01/app/common/widgets/custom_property_tile.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../common/widgets/app_text.dart';
import '../../common/widgets/custom_cache_network_image.dart';
import '../../data/values/constants.dart';
import '../../data/values/styles/app_colors.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final controller = Get.find<DashBoardController>();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await controller.fetchLocationAndAddress();
      if (controller.profileData.value == null) {
        controller.getProfile();
      }
      controller.getProperties(isRefresh: true);

      scrollController.addListener(() {
        if (scrollController.hasClients &&
            (scrollController.position.pixels >=
                scrollController.position.maxScrollExtent)) {
          if (controller.propertyHaveMoreData.value) {
            controller.getProperties(isLoading: true);
          }
        }
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PopScope(
        canPop: false,
        child: GetBuilder<DashBoardController>(
          builder: (controller) {
            return SafeArea(
              child: Padding(
                padding: Dimens.edgeInsets20,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Dimens.twelve,
                            children: [
                              Obx(() {
                                return CustomCacheNetworkImage(
                                  img:
                                      controller
                                              .profileData
                                              .value
                                              ?.userProfile !=
                                          null
                                      ? '${ApiEndPoints.imageBaseUrl}${controller.profileData.value?.userProfile ?? ''}'
                                      : '',
                                  size: Dimens.fortyEight,
                                  imageRadius: Dimens.eight,
                                  userName:
                                      controller.profileData.value?.firstName ??
                                      '',
                                );
                              }),
                              Flexible(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: Dimens.eight,
                                  children: [
                                    Obx(() {
                                      return RichText(
                                        maxLines: 2,
                                        textAlign: TextAlign.start,
                                        text: TextSpan(
                                          text: "${TranslationKeys.hello.tr},",
                                          style: TextStyle(
                                            color: AppColors.colorA4A4A4,
                                            fontFamily:
                                                Constants.primaryFontFamily,
                                            fontSize: Dimens.sixteen,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          children: [
                                            TextSpan(
                                              text:
                                                  controller
                                                      .profileData
                                                      .value
                                                      ?.firstName
                                                      ?.capitalizeFirst ??
                                                  "",
                                              style: TextStyle(
                                                fontFamily:
                                                    Constants.primaryFontFamily,
                                                fontSize: Dimens.sixteen,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.colorWhite,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    Obx(() {
                                      return AppText(
                                        text:
                                            controller
                                                .currentAddress
                                                .value
                                                .isNotEmpty
                                            ? controller.currentAddress.value
                                            : controller
                                                      .profileData
                                                      .value
                                                      ?.address ??
                                                  '',
                                        fontSize: Dimens.twelve,
                                        textAlign: TextAlign.start,
                                        color: AppColors.colorWhite.withValues(
                                          alpha: .6,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      );
                                    }),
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
                              borderRadius: BorderRadius.circular(
                                Dimens.thirtyFive,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.colorWhite.withValues(
                                    alpha: .2,
                                  ),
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
                    Dimens.boxH24,
                    AppText(
                      text: TranslationKeys.findYourPerfectProperty.tr,
                      fontWeight: FontWeight.w700,
                      fontSize: Dimens.twentyFour,
                      textAlign: TextAlign.start,
                      maxLines: 2,
                    ),
                    Dimens.boxH24,
                    Row(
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
                            decoration: BoxDecoration(
                              color: AppColors.colorD6FF41,
                              borderRadius: BorderRadius.circular(
                                Dimens.twelve,
                              ),
                            ),
                            child: Padding(
                              padding: Dimens.edgeInsets12,
                              child: SvgPicture.asset(Assets.filter),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Dimens.boxH16,
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          await controller.getProperties(isRefresh: true);
                        },
                        child: Obx(() {
                          final list = controller.propertyList;
                          final hasMore = controller.propertyHaveMoreData.value;
                          final showMoreLoader =
                              controller.isFromPagination.value;

                          if (controller.propertyList.isEmpty && !hasMore) {
                            /// Show empty state widget when list is empty
                            return Center(
                              child: Text(
                                'No data found',
                                style: TextStyle(
                                  fontSize: Dimens.sixteen,
                                  color: AppColors.colorA4A4A4,
                                ),
                              ),
                            );
                          }
                          return ListView.builder(
                            controller: scrollController,
                            padding: Dimens.edgeInsets0.copyWith(
                              bottom: Dimens.fifty,
                            ),
                            itemCount: list.length + (hasMore ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index < list.length) {
                                final property = list[index];
                                return Padding(
                                  padding: Dimens.edgeInsets0.copyWith(
                                    bottom: Dimens.eighteen,
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      Get.toNamed(
                                        Routes.propertyDetailView,
                                        arguments: {
                                          "id":property.id,
                                        },
                                      );
                                    },
                                    child: CustomPropertyTile(
                                      imageUrl:
                                          property.images?.isNotEmpty == true
                                          ? "${ApiEndPoints.propertyImageBaseUrl}${property.images?.first}"
                                          : '',
                                      title: property.title ?? '',
                                      subTitle: property.location ?? '',
                                      price: property.price ?? '',
                                      isLiked: property.isLiked == 1,
                                      onTapLike: () {
                                        controller.likeDislikePost(
                                          property: property,
                                        );
                                      },
                                    ),
                                  ),
                                );
                              } else {
                                /// Pagination loader item
                                return showMoreLoader &&
                                        controller.propertyList.isNotEmpty
                                    ? const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    : Dimens.box0;
                              }
                            },
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
