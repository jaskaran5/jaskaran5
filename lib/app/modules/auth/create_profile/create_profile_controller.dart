import 'package:flutter/cupertino.dart';
import 'package:Gate01/app/common/widgets/countries_list.dart';
import 'package:get/get.dart';

class CreateProfileController extends GetxController {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final mobileNumber = TextEditingController();
  final aboutMe = TextEditingController();
  final location = TextEditingController();

  Country selectedCountry = Country(
    name: "Switzerland",
    flag: "🇨🇭",
    code: "CH",
    dialCode: "+41",
    minLength: 9,
    maxLength: 12,
  );
}
