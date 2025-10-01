import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../../../common/widgets/app_text.dart';
import '../../../common/widgets/search_location_common_view.dart';
import '../internationalization/translation_keys.dart';

class LocationServices {
  LocationServices._();

  static final LocationServices _instance = LocationServices._();

  static LocationServices get instance => _instance;

  /// used to get the location permission.
  Future<bool> isLocationPermissionGranted() async {
    try {
      final permission = await Geolocator.checkPermission();
      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (e) {
      return false;
    }
  }

  /// Requests location permission and returns true if permission is granted.
  static Future<bool> getLocationPermissionStatus() async {
    try {
      LocationPermission permissionStatus =
          await Geolocator.requestPermission();

      if (permissionStatus == LocationPermission.always ||
          permissionStatus == LocationPermission.whileInUse) {
        return true;
      } else if (permissionStatus == LocationPermission.deniedForever) {
        Utils.toastMessage(message: TranslationKeys.locationDenied.tr);
        Geolocator.openAppSettings();
        return false;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  /// Returns a human-readable address of the current location.
  static Future<Position?> getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      return position;
    } catch (e) {
      return null;
    }
  }

  /// Returns a human-readable address from given latitude and longitude.
  static Future<Placemark?> getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placeMarks = await placemarkFromCoordinates(lat, lng);
      if (placeMarks.isNotEmpty) {
        Placemark place = placeMarks.first;
        return place;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// used to return format address.
  static String formatPlaceMarkAddress(Placemark? placeMark) {
    if (placeMark == null) return 'Address not found';

    return [
      placeMark.street,
      placeMark.subLocality,
      placeMark.administrativeArea,
      placeMark.locality,
      placeMark.country,
    ].where((part) => part != null && part.trim().isNotEmpty).join(', ');
  }

  /// used to return the full address.
  static Future<String> getTheFullAddressFromLatLong({
    required double lat,
    required double lng,
  }) async {
    final placeMark = await getAddressFromLatLng(lat, lng);
    final address = formatPlaceMarkAddress(placeMark);
    return address;
  }

  /// Returns latitude and longitude from a human-readable address.
  static Future<Map<String, dynamic>?> getLatLngFromAddress(
    String address,
  ) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        final location = locations.first;
        return {"latitude": location.latitude, 'longitude': location.longitude};
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// show the location dialog
  static Future<bool> locationDialog() async {
    return await Get.dialog<bool>(
          AlertDialog(
            alignment: Alignment.bottomCenter,
            contentPadding: Dimens.edgeInsets0,
            backgroundColor: AppColors.color313136,
            shape: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Dimens.fifteen),
            ),
            content: Container(
              decoration: BoxDecoration(
                color: AppColors.color313136,
                borderRadius: BorderRadius.circular(Dimens.fifteen),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Dimens.boxH32,
                  Icon(
                    Icons.location_on_rounded,
                    size: Dimens.twentyFour,
                    color: AppColors.colorWhite,
                  ),
                  Padding(
                    padding: Dimens.edgeInsets20,
                    child: AppText(
                      text: TranslationKeys.enableLocation.tr,
                      fontSize: Dimens.eighteen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Dimens.boxH32,
                  Divider(color: AppColors.color3B3B3B, thickness: Dimens.two),

                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets20,
                      child: AppText(
                        text: TranslationKeys.doNotAllow.tr,
                        fontSize: Dimens.sixteen,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  Divider(color: AppColors.color3B3B3B, thickness: Dimens.two),
                  GestureDetector(
                    onTap: () async {
                      final granted = await getLocationPermissionStatus();
                      Get.back(result: granted);
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets20,
                      child: AppText(
                        text: TranslationKeys.allow.tr,
                        fontSize: Dimens.sixteen,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ) ??
        false;
  }

  /// used to fetch the location current.
  Future<LocationModel?> fetchCurrentLocationAndAddress() async {
    try {
      var isGranted = await isLocationPermissionGranted();
      Position? position;

      if (!isGranted) {
        /// Show dialog and ask for permission
        final grantedFromDialog = await locationDialog();
        if (!grantedFromDialog) return null;

        /// If user allowed, re-check the permission and fetch location
        isGranted = await isLocationPermissionGranted();
        if (!isGranted) return null;
      }

      /// Show loader and get current location
      Utils.loadingDialog();
      position = await getCurrentLocation();

      if (position == null) {
        Utils.closeDialog();
        return null;
      }

      final address = await getTheFullAddressFromLatLong(
        lat: position.latitude,
        lng: position.longitude,
      );
      Utils.closeDialog();
      debugPrint('current address is :$address');
      return LocationModel(
        fullAddress: address,
        lat: position.latitude.toString(),
        long: position.longitude.toString(),
      );
    } catch (e) {
      Utils.closeDialog(); // Ensure loader closes on error
      debugPrint('Error fetching location: $e');
      return null;
    }
  }

  String mapStyleJson() {
    return '''
[
  {
    "elementType": "geometry",
    "stylers": [{"color": "#1c1c1c"}]
  },
  {
    "elementType": "labels.icon",
    "stylers": [{"visibility": "off"}]
  },
  {
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#9e9e9e"}]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [{"color": "#1c1c1c"}]
  },
  {
    "featureType": "administrative",
    "elementType": "geometry",
    "stylers": [{"color": "#666666"}]
  },
  {
    "featureType": "poi",
    "elementType": "geometry",
    "stylers": [{"color": "#2e2e2e"}]
  },
  {
    "featureType": "poi.park",
    "elementType": "geometry",
    "stylers": [{"color": "#263c3f"}]
  },
  {
    "featureType": "road",
    "elementType": "geometry",
    "stylers": [{"color": "#2b2b2b"}]
  },
  {
    "featureType": "road",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#8a8a8a"}]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry",
    "stylers": [{"color": "#3c3c3c"}]
  },
  {
    "featureType": "transit",
    "elementType": "geometry",
    "stylers": [{"color": "#3a3a3a"}]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [{"color": "#121212"}]
  }
]
''';
  }

  /// used to get the routes distance.
  // static Future<double?> getRouteDistance({
  //   required double pickupLat,
  //   required double pickupLng,
  //   required double dropOffLat,
  //   required double dropOffLng,
  // }) async {
  //   final diO = dio.Dio();
  //
  //   final url = 'https://routes.googleapis.com/directions/v2:computeRoutes';
  //
  //   final headers = {
  //     'Content-Type': 'application/json',
  //     'X-Goog-Api-Key': Constants.googleApiKey,
  //     'X-Goog-FieldMask': 'routes.distanceMeters,routes.duration',
  //   };
  //
  //   final body = {
  //     "origin": {
  //       "location": {
  //         "latLng": {"latitude": pickupLat, "longitude": pickupLng}
  //       }
  //     },
  //     "destination": {
  //       "location": {
  //         "latLng": {"latitude": dropOffLat, "longitude": dropOffLng}
  //       }
  //     },
  //     "travelMode": "DRIVE",
  //     "routingPreference": "TRAFFIC_AWARE"
  //   };
  //
  //   try {
  //     final response = await diO.post(
  //       url,
  //       data: body,
  //       options: dio.Options(headers: headers),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = response.data;
  //       final distanceMeters = data['routes'][0]['distanceMeters'];
  //       final duration = data['routes'][0]['duration'];
  //
  //       debugPrint('Distance (meters): $distanceMeters');
  //       debugPrint('Duration: $duration');
  //
  //       return distanceMeters?.toDouble();
  //     } else {
  //       debugPrint('Failed to get route. Status: ${response.statusCode}');
  //       return null;
  //     }
  //   } catch (e) {
  //     debugPrint('Error fetching route distance: $e');
  //     return null;
  //   }
  // }

  /// create poly line.
  //   Future<List<LatLng>> _createPolyline({
  //     required double startLat,
  //     required double startLng,
  //     required double destLat,
  //     required double destLng,
  //   }) async {
  //   List<LatLng> polylineCoordinates = [];
  //     PolylinePoints polylinePoints = PolylinePoints();
  //
  //     /// Replace with your actual Google API key
  //     String googleAPIKey = AppConstants.googleApiKey;
  //
  //     PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
  //       googleAPIKey,
  //       PointLatLng(startLat, startLng),
  //       PointLatLng(destLat, destLng),
  //     );
  //
  //     if (result.status == 'OK') {
  //       polylineCoordinates.clear();
  //       for (var point in result.points) {
  //         polylineCoordinates.add(LatLng(point.latitude, point.longitude));
  //       }
  //
  //       debugPrint("Polyline created with ${polylineCoordinates.length} points");
  //       return polylineCoordinates;
  //
  //     } else {
  //       debugPrint("Polyline error: ${result.errorMessage}");
  //       return [];
  //     }
  // }
}
