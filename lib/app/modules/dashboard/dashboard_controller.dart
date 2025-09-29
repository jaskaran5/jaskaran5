import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/profile_model.dart';
import 'package:Gate01/app/data/values/location_services/custom_marker.dart';

import 'package:flutter/material.dart';
import 'package:Gate01/app/modules/map/google_map_view.dart';
import 'package:Gate01/app/modules/home/home_view.dart';
import 'package:Gate01/app/modules/liked/liked_view.dart';
import 'package:Gate01/app/modules/settings/settings_view.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:widget_to_marker/widget_to_marker.dart';

import '../../data/api_helper/api_end_points.dart';
import '../../data/values/location_services/location_services.dart' show LocationServices;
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
      addMarker();
      await Future.delayed(Duration(milliseconds: 250));
      fetchLocationAndAddress();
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

  /// used for show the notification
  RxBool enableNotification = false.obs;

  /// used for show the profile data .
  Rx<ProfileModel?> profileData = Rx<ProfileModel?>(null);

  ///delete account api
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
    Position? position;

    /// Step 1: Check if location permission is granted
    final isGranted = await LocationServices.instance
        .isLocationPermissionGranted();

    if (!isGranted) {
      /// Step 2: Show custom location dialog which handles loading internally
      position = await LocationServices.locationDialog();
    } else {
      /// Step 3: If already granted, show loading and get location
      position = await LocationServices.getCurrentLocation();
    }

    /// Step 4: If still null, show error and return
    if (position == null) {
      return;
    }

    /// Step 5: Show loading, fetch address, and update values
    Utils.loadingDialog();

    final latLng = LatLng(position.latitude, position.longitude);
    final address = await LocationServices.getTheFullAddressFromLatLong(
      lat: latLng.latitude,
      lng: latLng.longitude,
    );

    Utils.closeDialog();
    debugPrint('fetch address:$address');
    currentLatLong = latLng;
    currentAddress.value = address;
    update(['mapView']);
  }

  Set<Marker> markers = <Marker>{};

  RxString selectedMapId = ''.obs;

  final List<Map<String, dynamic>> locationData = [
    {
      "latLng": LatLng(30.70699, 76.691372), // Sector 74, Mohali
      "imageUrl":
          "https://thumbs.dreamstime.com/b/environment-earth-day-hands-trees-growing-seedlings-bokeh-green-background-female-hand-holding-tree-nature-field-118143566.jpg",
    },
    {
      "latLng": LatLng(30.70894, 76.68755), // Sector 74, Mohali
      "imageUrl":
          "https://thumbs.dreamstime.com/b/environment-earth-day-hands-trees-growing-seedlings-bokeh-green-background-female-hand-holding-tree-nature-field-118143566.jpg",
    },
    {
      "latLng": LatLng(30.7099062, 76.704571), // Sector 74A, Mohali
      "imageUrl":
          "https://thumbs.dreamstime.com/b/environment-earth-day-hands-trees-growing-seedlings-bokeh-green-background-female-hand-holding-tree-nature-field-118143566.jpg",
    },
    {
      "latLng": LatLng(
        30.716588,
        76.701648,
      ), // Phase 7, Industrial Area, Mohali
      "imageUrl":
          "https://thumbs.dreamstime.com/b/environment-earth-day-hands-trees-growing-seedlings-bokeh-green-background-female-hand-holding-tree-nature-field-118143566.jpg",
    },
  ];

  /// add customMarker
  Future<void> addMarker() async {
    final Set<Marker> newMarkers = {};

    for (int i = 0; i < locationData.length; i++) {
      final data = locationData[i];
      final LatLng latLng = data['latLng'];
      final String imageUrl = data['imageUrl'];

      final bool isSelected = i.toString() == selectedMapId.value;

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
          position: latLng,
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
}
