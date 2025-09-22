import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/values/internationalization/translation.dart';

class SettingController extends GetxController {
  final email = TextEditingController();
  final subject = TextEditingController();
  final message = TextEditingController();

  var selectedLanguage = AppTranslations.defaultLanguage.obs;



}
