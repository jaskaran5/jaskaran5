import 'package:Gate01/app/modules/liked/favorite_controller.dart';
import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../common/widgets/custom_property_tile.dart';
import '../../data/api_helper/api_end_points.dart';
import '../../data/values/styles/dimens.dart';
import '../../routes/app_pages.dart';

class LikedView extends StatelessWidget {
  const LikedView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: CustomAppbarWidget(
          title: TranslationKeys.likedProperties.tr,
          showBackButton: false,
          toolbarHeight: Dimens.sixty,
        ),
        body: GetBuilder<FavoriteController>(
          init: FavoriteController(),
          builder: (controller) {
            return Container(
              decoration: BoxDecoration(
                color: AppColors.color121214,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Dimens.thirtyTwo),
                  topLeft: Radius.circular(Dimens.thirtyTwo),
                ),
              ),
              child: RefreshIndicator(
                onRefresh: () async {
                  await controller.getFavProperties(isRefresh: true);
                },
                child: Padding(
                  padding: Dimens.edgeInsets20,
                  child: Obx(() {
                    final list = controller.favoriteList;
                    final hasMore = controller.favoriteHsMoreData.value;
                    final showMoreLoader = controller.isFromPagination.value;

                    if (controller.favoriteList.isEmpty && !hasMore) {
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
                      padding: Dimens.edgeInsets0.copyWith(
                        top: Dimens.twentyFour,
                        bottom: Dimens.fifty,
                      ),
                      itemCount: list.length + (hasMore ? 1 : 0),
                      physics: AlwaysScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index < list.length) {
                          final favorite = list[index];
                          return Padding(
                            padding: Dimens.edgeInsets0.copyWith(
                              bottom: Dimens.eighteen,
                            ),
                            child: InkWell(
                              onTap: () {
                                Get.toNamed(
                                  Routes.propertyDetailView,
                                  arguments: {
                                    'id':favorite.propertyID,
                                    'isFromFavorite':true,
                                  },
                                );
                              },
                              child: CustomPropertyTile(
                                imageUrl: favorite.images?.isNotEmpty == true
                                    ? "${ApiEndPoints.propertyImageBaseUrl}${favorite.images?.first}"
                                    : '',
                                title: favorite.title ?? '',
                                subTitle: favorite.location ?? '',
                                price: favorite.price ?? '',
                                isLiked: true,
                                onTapLike: () {
                                  controller.likeDislikePost(
                                    property: favorite,
                                  );
                                },
                              ),
                            ),
                          );
                        } else {
                          /// Pagination loader item
                          return showMoreLoader &&
                                  controller.favoriteList.isNotEmpty
                              ? const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16),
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
            );
          },
        ),
      ),
    );
  }
}
