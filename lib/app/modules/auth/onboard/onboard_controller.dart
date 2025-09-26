import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/language_model.dart';

class OnBoardController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  Rx<LanguageModel> selectedLanguage = LanguageModel(
    flag: Assets.flagUs,
    label: 'English',
    code: 'en',
  ).obs;

  RxBool showLanguageList = false.obs;

  /// api to change the language
  Future<void> changeLanguage() async {
    try {
      final body = {"language": selectedLanguage.value.code};
      apiHelper
          .postApi(ApiEndPoints.changeLanguage, body)
          .apiResponse(
            showLoading: false,
            (response) {
              if (response.success == true) {
                print('data:${response.data}');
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
}
