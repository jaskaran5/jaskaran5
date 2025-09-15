import 'package:flutter/cupertino.dart';
import 'package:gate_01/app/common/widgets/countries_list.dart';
import 'package:get/get.dart';

class CreateProfileController extends GetxController {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final mobileNumber = TextEditingController();
  final aboutMe = TextEditingController();
  final location = TextEditingController();

  Country selectedCountry = Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "+1",
    minLength: 10,
    maxLength: 10,
  );
}
