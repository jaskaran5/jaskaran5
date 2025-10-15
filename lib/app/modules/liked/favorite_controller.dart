import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/property_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/api_helper/api_end_points.dart';
import '../../data/values/utils.dart';

class FavoriteController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  /// used for the pagination
  int pageNo = 0;

  /// used for showing hit the api when more data .
  RxBool favoriteHsMoreData = true.obs;

  /// used for pagination loading .
  RxBool isFromPagination = false.obs;

  /// used for showing this list.
  RxList<PropertyModel> favoriteList = <PropertyModel>[].obs;

  final ScrollController scrollController = ScrollController();

  Future<void> getFavProperties({
    bool isRefresh = false,
    bool isPagination = false,
  }) async {
    if (isRefresh) {
      pageNo = 0;
      favoriteHsMoreData.value = true;
      favoriteList.clear();
    }

    isFromPagination.value = isPagination;

    try {
      final body = {'pageNo': pageNo, 'limit': 10};

      await apiHelper
          .postApi(ApiEndPoints.favoriteLists, body)
          .apiResponse(
            showLoading: false,
            (response) {
              if (response.success == true && response.data != null) {
                List<PropertyModel> fetchedProperties =
                    List<PropertyModel>.from(
                      response.data.map((x) => PropertyModel.fromJson(x)),
                    );

                /// If less than limit, no more data
                if (fetchedProperties.length < 10) {
                  favoriteHsMoreData.value = false;
                } else {
                  pageNo++;
                }
                isFromPagination.value = false;
                favoriteList.addAll(fetchedProperties);
              } else {
                favoriteHsMoreData.value = false;
                isFromPagination.value = false;
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('getProperties Error ${e.toString()} and stack $s');
      favoriteHsMoreData.value = false;
      isFromPagination.value = false;
      Utils.toastMessage(message: e.toString());
    }
  }

  /// used to like and dislike Favorite property.
  Future<void> likeDislikePost({required PropertyModel property}) async {
    try {
      final body = {
        "propertyID": property.propertyID,
        "type": property.isLiked,
        "listingID": property.propertyListingID,
      };
      apiHelper
          .postApi(ApiEndPoints.likeUnlikeProperty, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                favoriteList.removeWhere(
                  (element) => element.propertyID == property.propertyID,
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('likeDislikePost Error ${e.toString()} and stack $s');
      Utils.toastMessage(message: e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getFavProperties(isRefresh: true);
      scrollController.addListener(() {
        if (scrollController.hasClients) {
          if (scrollController.position.pixels >
              scrollController.position.maxScrollExtent) {
            if (favoriteHsMoreData.value) {
              getFavProperties(isPagination: true);
            }
          }
        }
      });
    });
  }

  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
  }
}
