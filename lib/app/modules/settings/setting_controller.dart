import 'package:flutter/cupertino.dart';
import 'package:gate_01/app/common/internationalization/translation.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  final email = TextEditingController();
  final subject = TextEditingController();
  final message = TextEditingController();

  var selectedLanguage = AppTranslations.defaultLanguage.obs;



}
