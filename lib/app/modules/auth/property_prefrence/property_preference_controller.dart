import 'dart:convert';

import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/get_prefrence_model.dart';
import 'package:Gate01/app/data/models/property_prefrence_model.dart';
import 'package:Gate01/app/data/models/property_type_model.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/widgets/common_success_view.dart';
import '../../../common/widgets/search_location_common_view.dart';
import '../../../data/values/assets.dart';

class PropertyPreferenceController extends GetxController {
  final ApiHelper apiHelper = ApiHelper.to;

  /// 🎯 Reactive State Variables

  final searchLocation = TextEditingController();

  /// Size range in m²
  final Rx<RangeValues> sizeRange = const RangeValues(50, 300).obs;

  /// Budget range (CHF)
  final Rx<RangeValues> budgetRange = const RangeValues(1000, 5000).obs;

  /// Rent/Buy toggle
  final List<PropertyPreferenceModel> lookingForList = [
    PropertyPreferenceModel(title: TranslationKeys.buy.tr),
    PropertyPreferenceModel(title: TranslationKeys.rent.tr),
  ];

  /// Property Types (from API)
  final RxList<PropertyTypeModel> propertyTypesList = <PropertyTypeModel>[].obs;

  /// Locations list
  final RxList<LocationModel> locationsList = <LocationModel>[].obs;

  /// 🏙️ Locations

  void addLocationIfNotExists(LocationModel? selectedLocation) {
    if (selectedLocation == null) return;

    final exists = locationsList.any(
      (loc) =>
          loc.city == selectedLocation.city &&
          loc.country == selectedLocation.country &&
          loc.lat == selectedLocation.lat &&
          loc.long == selectedLocation.long,
    );

    if (!exists) {
      locationsList.add(selectedLocation);
      debugPrint('✅ Location added: ${selectedLocation.city}');
    } else {
      debugPrint('⚠️ Location already exists');
    }
  }

  void removeLocation(String data) {
    locationsList.removeWhere((loc) => loc.fullAddress == data);
    debugPrint('🗑️ Location removed: $data');
  }

  /// 💰 Rent / Buy Toggle

  void selectLookingTo(PropertyPreferenceModel selectedData) {
    for (var item in lookingForList) {
      item.isSelected = (item.title == selectedData.title);
    }

    final isBuy = selectedData.title.toLowerCase() == 'buy';
    final newRange = isBuy
        ? const RangeValues(1100000, 3500000)
        : const RangeValues(1000, 5000);

    /// Ensure budget range is valid
    final current = budgetRange.value;
    if (current.start < newRange.start || current.end > newRange.end) {
      budgetRange.value = newRange;
    } else {
      budgetRange.refresh(); // Trigger UI rebuild
    }

    update(); // For GetBuilder
  }

  /// 🏠 Property Type Selection

  void togglePropertyTypeSelection(PropertyTypeModel selected) {
    // If you want MULTI-SELECT:
    for (final item in propertyTypesList) {
      if (item.type == selected.type) {
        item.isSelected = !item.isSelected;
        break;
      }
    }

    propertyTypesList.refresh();
  }

  /// 📡 API: Get Preference Data
  Future<void> getPreferenceData() async {
    try {
      apiHelper
          .getApi(ApiEndPoints.getPreference)
          .apiResponse(
            showLoading: false,
            (response) {
              if (response.success == true) {
                if (response.data != null) {
                  final data = GetPreferenceModel.fromJson(response.data);

                  /// 🎯 Update 'purpose' (Buyer / Rent)
                  for (var item in lookingForList) {
                    item.isSelected =
                        data.purpose?.toLowerCase() ==
                        item.title.toLowerCase();
                  }

                  /// 💰 Update Budget Range
                  final minBudget = (data.budgetRangeMin ?? 0).toDouble();
                  final maxBudget = (data.budgetRangeMax ?? 0).toDouble();
                  budgetRange.value = RangeValues(minBudget, maxBudget);

                  /// 📏 Update Size Range
                  final minSize =
                      double.tryParse(data.sizeRangeMin.toString()) ?? 0;
                  final maxSize =
                      double.tryParse(data.sizeRangeMax.toString()) ?? 0;
                  sizeRange.value = RangeValues(minSize, maxSize);

                  /// 🏠 Update Property Types selection
                  if (data.propertyTypes != null &&
                      data.propertyTypes!.isNotEmpty) {
                    for (var type in propertyTypesList) {
                      type.isSelected = data.propertyTypes!.contains(type.type);
                    }
                  }

                  /// 📍 Update Cities (if available)
                  if (data.cities != null && data.cities?.isNotEmpty == true) {
                    locationsList.assignAll(
                      data.cities!
                          .map(
                            (city) => LocationModel(
                              fullAddress: city,
                              city: city,
                              country: '',
                              lat: null,
                              long: null,
                            ),
                          )
                          .toList(),
                    );
                  }

                  /// 🔄 Refresh observables
                  budgetRange.refresh();
                  sizeRange.refresh();
                  propertyTypesList.refresh();
                  locationsList.refresh();
                  update();
                }
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('❌ getPreferenceData Error: $e\n$s');
      Utils.toastMessage(message: e.toString());
    }
  }

  ///📡 API: Get Property Types

  Future<void> getPropertyTypes() async {
    try {
      await apiHelper
          .getApi(ApiEndPoints.getPropertyTypes)
          .apiResponse(
            (response) {
              if (response.success == true && response.data != null) {
                final dataList = response.data as List<dynamic>;
                final types = dataList
                    .map((e) => PropertyTypeModel.fromJson(e))
                    .toList();
                propertyTypesList.assignAll(types);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('❌ getPropertyTypes Error: $e\n$s');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// 📡 API: Post Preference Data
  Future<void> postPreferenceData() async {
    try {
      final budgetValue = budgetRange.value;
      final purpose =
          lookingForList.firstWhereOrNull((e) => e.isSelected)?.title ?? '';

      // send list instead of joined strings
      final List<String?> selectedCities = locationsList
          .map((e) => e.fullAddress)
          .toList();

      final List<String> selectedPropertyTypes = propertyTypesList
          .where((e) => e.isSelected)
          .map((e) => e.type)
          .toList();

      final body = {
        'purpose': purpose,
        'cities': jsonEncode(
          selectedCities.isEmpty ? [] : selectedCities,
        ), // ✅ list of cities
        'budgetRangeMin': budgetValue.start.toStringAsFixed(0),
        'budgetRangeMax': budgetValue.end.toStringAsFixed(0),
        'propertyTypes': jsonEncode(
          selectedPropertyTypes.isEmpty ? [] : selectedPropertyTypes,
        ), // ✅ list of property types
        'sizeRangeMin': sizeRange.value.start.round(),
        'sizeRangeMax': sizeRange.value.end.round(),
        'rangeType': "m²", // ✅ always send m²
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
      debugPrint('❌ postPreferenceData Error: $e\n$s');
      Utils.toastMessage(message: e.toString());
    }
  }

  @override
  void onReady() {
    super.onReady();
    Future.wait([
      getPropertyTypes().whenComplete(() {
        getPreferenceData();
      }),
    ]);
  }

  @override
  void onClose() {
    searchLocation.dispose();
    super.onClose();
  }
}
