import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:Gate01/app/common/widgets/countries_list.dart';
import 'package:get/get.dart';

class CreateProfileController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final mobileNumber = TextEditingController();
  final aboutMe = TextEditingController();
  final location = TextEditingController();

  Rx<String?> selectedGender = Rx<String?>(null);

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
      location: location.text.trim(),
    );

    if (isValid) {
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  /// create and edit profile api
  void createEditProfile() async {
    try {
      apiHelper
          .postApi('', {})
          .apiResponse(
            (response) {},
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('createEditProfile error :${e.toString()} line $s');
      Utils.toastMessage(message: e.toString());
    }
  }
}
