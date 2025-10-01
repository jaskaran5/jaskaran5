import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/internationalization/translation.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/language_model.dart';

class OnBoardController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  Rx<LanguageModel> selectedLanguage = LanguageModel(
    flag: Assets.flagFrance,
    label: 'French',
    code: 'fr',
  ).obs;

  RxBool showLanguageList = false.obs;

  /// api to change the language
  Future<void> changeLanguage({required String selectedLangCode}) async {
    try {
      final body = {"language": selectedLangCode};
      apiHelper
          .postApi(ApiEndPoints.changeLanguage, body)
          .apiResponse(
            showLoading: true,
            (response) {
              if (response.success == true) {
                AppTranslations.changeLanguage(languageCode: selectedLangCode);
                final language = AppTranslations.getSelectedLanguage();
                if (language != null) {
                  selectedLanguage.value = language;
                }
                Utils.toastMessage(
                  message: response.message ?? '',
                  isError: false,
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint(
        'Change Language api error ${e.toString()} and line ${s.toString()}',
      );
      Utils.toastMessage(message: e.toString());
    }
  }

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final selectedLang = AppTranslations.getSelectedLanguage();
      if (selectedLang != null) {
        selectedLanguage.value = selectedLang;
      }
    });
    super.onInit();
  }
}
