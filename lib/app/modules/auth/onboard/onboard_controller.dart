import 'package:gate_01/app/data/values/assets.dart';
import 'package:get/get.dart';

import '../../../common/internationalization/language_model.dart';

class OnBoardController extends GetxController {
  Rx<LanguageModel> selectedLanguage = LanguageModel(
    flag: Assets.flagUs,
    label: 'English',
    code: 'en',
  ).obs;

  RxBool showLanguageList = false.obs;
}
