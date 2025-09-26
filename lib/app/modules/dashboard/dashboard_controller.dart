import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/profile_model.dart';

import 'package:flutter/material.dart';
import 'package:Gate01/app/modules/map/google_map_view.dart';
import 'package:Gate01/app/modules/home/home_view.dart';
import 'package:Gate01/app/modules/liked/liked_view.dart';
import 'package:Gate01/app/modules/settings/settings_view.dart';
import 'package:get/get.dart';

import '../../data/api_helper/api_end_points.dart';
import '../../data/values/utils.dart';

class DashBoardController extends GetxController {
  /// used for apis.
  ApiHelper apiHelper = ApiHelper.to;

  /// used for save the selected tab.
  var selectedIndex = 0.obs;

  /// used for change the tab .
  void changeTabIndex(int index) {
    printInfo(info: 'Selected Tab $index');
    selectedIndex.value = index;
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
}
