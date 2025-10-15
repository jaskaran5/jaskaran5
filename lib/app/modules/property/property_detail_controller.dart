import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/property_detail_model.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:Gate01/app/modules/liked/favorite_binidngs.dart';
import 'package:Gate01/app/modules/liked/favorite_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../data/values/styles/dimens.dart';

class PropertyDetailController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;
  RxBool isFromFav = false.obs;
  @override
  void onInit() {
    super.onInit();
    var map = Get.arguments;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (map != null &&
          map is Map &&
          map.containsKey('id') &&
          map['id'] != null) {
        getPropertyDetail(id: map['id']);
      }
      if (map.containsKey('isFromFavorite') && map['isFromFavorite'] != null) {
        isFromFav.value = map['isFromFavorite'];
      }
    });
  }

  /// used for the property detail.
  PropertyDetailModel? propertyDetailData;

  /// used to create the google map
  GoogleMapController? googleMapController;

  /// used for show the map current lat long
  LatLng propertyLatLng = const LatLng(0.0, 0.0);

  ///used for the show marker on the map.
  Set<Marker> mapMarkers = {};

  ///used to create the map.
  void onMapCreated({required GoogleMapController controller}) {
    googleMapController = controller;
    updateMapLocation();
  }

  /// used to update the marker
  void updateMapLocation() {
    final lat = double.tryParse(propertyDetailData?.latitude ?? "0.0") ?? 0.0;
    final lng = double.tryParse(propertyDetailData?.longitude ?? "0.0") ?? 0.0;
    propertyLatLng = LatLng(lat, lng);

    mapMarkers = {
      Marker(
        markerId: MarkerId(propertyDetailData?.id.toString() ?? '0'),
        position: propertyLatLng,
      ),
    };

    /// Animate camera instead of rebuilding map
    if (googleMapController != null) {
      googleMapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: propertyLatLng, zoom: Dimens.eleven),
        ),
      );
    }

    update(['map_view']); // Rebuild marker layer if needed
  }

  /// used to get the property detail api.
  Future<void> getPropertyDetail({required int id}) async {
    try {
      await apiHelper
          .getApi("${ApiEndPoints.getPropertyDetail}$id")
          .apiResponse(
            (response) {
              if (response.success == true) {
                if (response.data != null) {
                  propertyDetailData = PropertyDetailModel.fromJson(
                    response.data,
                  );
                  updateMapLocation();
                }
                update(['detail_view']);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint(
        'getPropertyDetail api error ${e.toString()} and line number ${s.toString()}',
      );
      Utils.toastMessage(message: e.toString());
    }
  }

  final dashController = Get.find<DashBoardController>();

  /// Toggles the like/dislike state of a property.
  Future<void> likeDislikePost() async {
    final isLiking = propertyDetailData?.isLiked == 0;

    final body = {
      "propertyID": propertyDetailData?.id,
      "type": isLiking ? 1 : 0,
      if (!isLiking) "listingID": propertyDetailData?.listingId,
    };

    try {
      await apiHelper
          .postApi(ApiEndPoints.likeUnlikeProperty, body)
          .apiResponse(
            showLoading: false,
            (response) {
              if (response.success == true) {
                /// Update the like status directly
                propertyDetailData?.isLiked = isLiking ? 1 : 0;

                if (isFromFav.value) {
                  if (!Get.isRegistered<FavoriteController>()) {
                    FavoriteBindings().dependencies();
                  }
                  final favC = Get.find<FavoriteController>();
                  final favIndex = favC.favoriteList.indexWhere(
                    (element) => element.propertyID == propertyDetailData?.id,
                  );
                  if (favIndex != -1) {
                    favC.favoriteList.removeAt(favIndex);
                    favC.update();
                  }
                } else {
                  /// Also update the property in dashboard list
                  final index = dashController.propertyList.indexWhere(
                    (element) => element.id == propertyDetailData?.id,
                  );
                  if (index != -1) {
                    dashController.propertyList[index].isLiked = isLiking
                        ? 1
                        : 0;
                  }
                  dashController.update();
                }
                update(['detail_view']);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? 'Something went wrong');
            },
          );
    } catch (e, s) {
      debugPrint('likeDislikePost Error: $e\nStackTrace: $s');
      Utils.toastMessage(message: 'Failed to update like status.');
    }
  }
}
