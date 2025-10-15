import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/profile_model.dart';
import 'package:Gate01/app/data/values/location_services/custom_marker.dart';

import 'package:flutter/material.dart';
import 'package:Gate01/app/modules/map/google_map_view.dart';
import 'package:Gate01/app/modules/home/home_view.dart';
import 'package:Gate01/app/modules/liked/liked_view.dart';
import 'package:Gate01/app/modules/settings/settings_view.dart';

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:widget_to_marker/widget_to_marker.dart';

import '../../data/api_helper/api_end_points.dart';
import '../../data/models/property_model.dart';
import '../../data/values/location_services/location_services.dart'
    show LocationServices;
import '../../data/values/utils.dart';

class DashBoardController extends GetxController {
  /// used for apis.
  ApiHelper apiHelper = ApiHelper.to;

  /// used for save the selected tab.
  var selectedIndex = 0.obs;

  /// used for change the tab .
  void changeTabIndex(int index) async {
    printInfo(info: 'Selected Tab $index');
    selectedIndex.value = index;
    if (index == 1) {
      await Future.delayed(Duration(milliseconds: 250));
      await fetchLocationAndAddress();
      getMapData();
    }
  }

  /// used for return the views.
  Widget viewsList({required int selectedIndex}) {
    switch (selectedIndex) {
      case 0:
        return HomeView();
      case 1:
        return GoogleMapView();
      case 2:
        return LikedView();
      case 3:
        return SettingsView();

      default:
        return HomeView();
    }
  }

  /// used to search the property
  final searchTextEditingController = TextEditingController();

  /// used for show the notification
  RxBool enableNotification = false.obs;

  /// used for show the profile data .
  Rx<ProfileModel?> profileData = Rx<ProfileModel?>(null);

  ///get profile api
  Future<void> getProfile({bool showLoading = true}) async {
    try {
      await apiHelper
          .getApi(ApiEndPoints.getProfile)
          .apiResponse(
            showLoading: showLoading,
            (response) {
              if (response.success == true) {
                if (response.data != null) {
                  final data = ProfileModel.fromJson(
                    response.data as Map<String, dynamic>,
                  );
                  profileData.value = data;
                  enableNotification.value = data.isNotification == 1
                      ? true
                      : false;
                }
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('getProfile Error ${e.toString()} and line number $s');
      Utils.toastMessage(message: e.toString());
    }
  }

  LatLng? currentLatLong;
  RxString currentAddress = ''.obs;

  /// Used to get the location permission, fetch current coordinates and address
  Future<void> fetchLocationAndAddress() async {
    final result = await LocationServices.instance
        .fetchCurrentLocationAndAddress();
    if (result != null) {
      currentLatLong = LatLng(
        double.tryParse(result.lat ?? '0.0') ?? 0.0,
        double.tryParse(result.long ?? '0.0') ?? 0.0,
      );
      currentAddress.value = result.fullAddress ?? '';
    }
    update(['mapView']);
  }

  Set<Marker> markers = <Marker>{};

  RxString selectedMapId = ''.obs;

  /// add customMarker
  Future<void> addMarker() async {
    final Set<Marker> newMarkers = {};

    for (int i = 0; i < mapList.length; i++) {
      final data = mapList[i];
      // final LatLng latLng = data;
      final String imageUrl = data.images?.isEmpty == true
          ? ''
          : "${ApiEndPoints.propertyImageBaseUrl}${data.images?.first}";

      final bool isSelected = data.id.toString() == selectedMapId.value;

      final BitmapDescriptor customIcon =
          await CustomMarker(
            image: imageUrl,
            isSelected: isSelected,
          ).toBitmapDescriptor(
            logicalSize: Size(150, 150),
            imageSize: Size(150, 200),
          );

      newMarkers.add(
        Marker(
          markerId: MarkerId(i.toString()),
          // position: ,
          icon: customIcon,
          onTap: () {
            if (selectedMapId.value != i.toString()) {
              selectedMapId.value = i.toString();
              addMarker();
            }
          },
        ),
      );
    }

    markers.addAll(newMarkers);
    update(['mapView']);
  }

  int pageNo = 0;
  RxBool propertyHaveMoreData = true.obs;
  RxBool isFromPagination = false.obs;

  RxList<PropertyModel> propertyList = <PropertyModel>[].obs;

  Future<void> getProperties({
    bool isRefresh = false,
    bool isLoading = false,
  }) async {
    if (isRefresh) {
      propertyList.clear();
      pageNo = 0;
      propertyHaveMoreData.value = true;
    }

    isFromPagination.value = isLoading;

    try {
      final body = {'pageNo': pageNo, 'limit': 10};

      await apiHelper
          .postApi(ApiEndPoints.getProperties, body)
          .apiResponse(
            showLoading: !isLoading,
            (response) {
              if (response.success == true && response.data != null) {
                List<PropertyModel> fetchedProperties =
                    List<PropertyModel>.from(
                      response.data.map((x) => PropertyModel.fromJson(x)),
                    );

                /// If less than limit, no more data
                if (fetchedProperties.length < 10) {
                  propertyHaveMoreData.value = false;
                } else {
                  pageNo++;
                }

                propertyList.addAll(fetchedProperties);
                isFromPagination.value = false;
              } else {
                propertyHaveMoreData.value = false;
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('getProperties Error ${e.toString()} and stack $s');
      propertyHaveMoreData.value = false;
      isFromPagination.value = false;
      Utils.toastMessage(message: e.toString());
    }
  }

  /// Toggles the like/dislike state of a property.
  Future<void> likeDislikePost({required PropertyModel property}) async {
    final isLiking = property.isLiked == 0;

    final body = {
      "propertyID": property.id,
      "type": isLiking ? 1 : 0,
      if (!isLiking) "listingID": property.listingID,
    };

    try {
      await apiHelper
          .postApi(ApiEndPoints.likeUnlikeProperty, body)
          .apiResponse(
            showLoading: false,
            (response) {
              if (response.success == true) {
                final index = propertyList.indexWhere(
                  (p) => p.id == property.id,
                );
                if (index != -1) {
                  /// Toggle like status
                  var updatedProperty = propertyList[index];
                  updatedProperty.isLiked = isLiking ? 1 : 0;
                  update();
                }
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

  RxList<PropertyModel> mapList = <PropertyModel>[].obs;

  /// used to get the map data
  Future<void> getMapData({bool isFromSearch = false}) async {
    try {
      final body = {
        "latitude": currentLatLong?.latitude,
        "longitude": currentLatLong?.longitude,
        if (isFromSearch) "search": searchTextEditingController.text.trim(),
      };
      mapList.clear();
      await apiHelper
          .postApi(ApiEndPoints.mapData, body)
          .apiResponse(
            (response) {
              if (response.success == true && response.data != null) {
                List<PropertyModel> fetchedProperties =
                    List<PropertyModel>.from(
                      response.data.map((x) => PropertyModel.fromJson(x)),
                    );
                mapList.addAll(fetchedProperties);
                addMarker();
              }
            },

            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('getMapData Error ${e.toString()} and stack $s');
      Utils.toastMessage(message: e.toString());
    }
  }
}
