import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/models/profile_model.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:Gate01/app/common/widgets/countries_list.dart';
import 'package:get/get.dart';

import '../../../common/widgets/search_location_common_view.dart';

class CreateProfileController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final mobileNumber = TextEditingController();
  final aboutMe = TextEditingController();
  Rx<LocationModel?> selectedLocation = Rx<LocationModel?>(null);
  Rx<String?> selectedGender = Rx<String?>(null);

  RxString image = ''.obs;
  Country selectedCountry = Country(
    name: "Switzerland",
    flag: "🇨🇭",
    code: "CH",
    dialCode: "+41",
    minLength: 9,
    maxLength: 12,
  );

  /// validator create profile.
  void profileValidator({required bool isFromEdit}) {
    final isValid = Validator.instance.profileValidator(
      firstName: firstName.text.trim(),
      lastName: lastName.text.trim(),
      phone: mobileNumber.text.trim(),
      location: selectedLocation.value?.fullAddress ?? '',
    );

    if (isValid) {
      createEditProfile(isFromEdit: isFromEdit);
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// create and edit profile api
  void createEditProfile({required bool isFromEdit}) async {
    try {
      final body = FormData({
        "image": image.value.isEmpty || image.value.contains('https')
            ? null
            : MultipartFile(image.value, filename: image.value.split('/').last),
        "firstName": firstName.text.trim(),
        "lastName": lastName.text.trim(),
        "phoneNumber": mobileNumber.text.trim(),
        "gender": selectedGender.value?.toLowerCase() ?? '',
        "about": aboutMe.text.trim(),
        "address": selectedLocation.value?.fullAddress ?? '',
        "latitude": selectedLocation.value?.lat ?? '',
        "longitude": selectedLocation.value?.long ?? '',
        "countryCode": selectedCountry.dialCode,
      });
      apiHelper
          .postApi(
            isFromEdit ? ApiEndPoints.editProfile : ApiEndPoints.createProfile,
            body,
          )
          .apiResponse(
            (response) {
              if (response.success == true) {
                if (isFromEdit) {
                  Get.back(result: true);
                  Utils.toastMessage(
                    message: response.message ?? '',
                    isError: false,
                  );
                } else {
                  LocalStorage.instance.write(
                    keyName: Constants.isLogin,
                    value: true,
                  );
                  Get.toNamed(Routes.choosePlanView);
                }
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('createEditProfile error :${e.toString()} line $s');
      Utils.toastMessage(message: e.toString());
    }
  }

  /// used to store the edit profile data .
  void storeEditValues({ProfileModel? model}) {
    if (model != null) {
      image.value = model.userProfile != null
          ? '${ApiEndPoints.imageBaseUrl}${model.userProfile}'
          : '';
      firstName.text = model.firstName ?? '';
      lastName.text = model.lastName ?? '';
      aboutMe.text = model.about ?? '';
      mobileNumber.text = model.phoneNumber ?? '';
      selectedGender.value = model.gender?.capitalizeFirst ?? '';
      selectedLocation.value = LocationModel(
        lat: model.latitude ?? '',
        long: model.longitude ?? '',
        fullAddress: model.address ?? '',
      );
    }
  }
}
