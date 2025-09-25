import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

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
  Future<bool> getLocationPermissionStatus() async {
    try {
      final permissionStatus = await Geolocator.requestPermission();
      return permissionStatus == LocationPermission.whileInUse ||
          permissionStatus == LocationPermission.always;
    } catch (e) {
      return false;
    }
  }

  /// Returns a human-readable address of the current location.
  Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await getLocationPermissionStatus();
      if (!hasPermission) return null;

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.bestForNavigation,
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
