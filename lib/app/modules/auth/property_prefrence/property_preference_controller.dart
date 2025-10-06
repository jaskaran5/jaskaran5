import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/property_prefrence_model.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_success_view.dart';
import '../../../common/widgets/search_location_common_view.dart';
import '../../../data/values/assets.dart';

class PropertyPreferenceController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  final searchLocation = TextEditingController();
  Rx<RangeValues> sizeRange = Rx<RangeValues>(RangeValues(50, 300));
  Rxn<RangeValues> budgetRange = Rxn<RangeValues>(null);

  RxBool isSqrFeet = true.obs;

  /// used to store the location list items .
  List<LocationModel> locationsList = <LocationModel>[];

  /// used to add the cities and location.
  void addLocationIfNotExists(LocationModel? selectedLocation) {
    if (selectedLocation == null) return;

    bool exists = locationsList.any(
      (loc) =>
          loc.city == selectedLocation.city &&
          loc.country == selectedLocation.country &&
          loc.lat == selectedLocation.lat &&
          loc.long == selectedLocation.long,
    );

    if (!exists) {
      locationsList.add(selectedLocation);
      debugPrint('Location added: ${selectedLocation.city}');
    } else {
      debugPrint('Location already exists');
    }
    update();
  }

  /// remove location data .
  void removeLocation(String data) {
    locationsList.removeWhere((loc) => loc.fullAddress == data);
    debugPrint('Location removed: $data');
    update();
  }

  List<PropertyPreferenceModel> lookingForList = [
    PropertyPreferenceModel(title: TranslationKeys.buy.tr),
    PropertyPreferenceModel(title: TranslationKeys.rent.tr),
  ];

  /// handle the request
  void selectLookingTo(String selectedTitle) {
    for (var item in lookingForList) {
      item.isSelected = (item.title == selectedTitle);
    }
    if (selectedTitle.toLowerCase() == 'buy') {
      budgetRange.value = RangeValues(1100000, 3500000);
    } else {
      budgetRange.value = RangeValues(1000, 5000);
    }
    update();
  }

  /// get the preference data
  Future<void> getPreferenceData() async {
    try {
      apiHelper
          .getApi(ApiEndPoints.getPreference)
          .apiResponse(
            (response) {
              if (response.success == true) {}
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint(
        'getPreferenceData Error is ${e.toString()} and line Number is ${s.toString()}',
      );
      Utils.toastMessage(message: e.toString());
    }
  }

  /// post the preference data
  Future<void> postPreferenceData() async {
    try {
      final budgetValue = budgetRange.value ?? RangeValues(1100000, 3500000);
      final body = {
        'purpose': lookingForList
            .firstWhereOrNull((element) => element.isSelected)
            ?.title,
        'cities': '',
        'budgetRangeMin': budgetValue.start,
        'budgetRangeMax': budgetValue.end,
        'propertyTypes': '',
        'sizeRangeMin': sizeRange.value.start,
        'sizeRangeMax': sizeRange.value.end,
        'rangeType': "m²",
      };

      apiHelper
          .postApi(ApiEndPoints.postPreference, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                LocalStorage.instance.write(
                  keyName: Constants.isLogin,
                  value: true,
                );
                Get.to(
                  () => CommonSuccessView(
                    successSvgPath: Assets.profileCompleted,
                    title: TranslationKeys.profileCompleted.tr,
                    subtitle: TranslationKeys.youCanStartExploringProperties.tr,
                    redirectionViewPath: Routes.dashBoardView,
                  ),
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint(
        'postPreferenceData Error is ${e.toString()} and line Number is ${s.toString()}',
      );
      Utils.toastMessage(message: e.toString());
    }
  }

  @override
  void onReady() {
    super.onReady();
    getPreferenceData();
  }
}
