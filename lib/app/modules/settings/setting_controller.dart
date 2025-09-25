import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../common/widgets/common_success_view.dart';
import '../../data/values/assets.dart';
import '../../data/values/internationalization/translation.dart';
import '../../data/values/internationalization/translation_keys.dart';
import '../../routes/app_pages.dart';

class SettingController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  final email = TextEditingController();
  final subject = TextEditingController();
  final message = TextEditingController();

  var selectedLanguage = AppTranslations.defaultLanguage.obs;

  /// used to clear the contact us fields.
  void clearContactUsFields() {
    email.clear();
    subject.clear();
    message.clear();
  }

  /// contact us validator.
  void contactUsValidator() {
    final isValid = Validator.instance.contactAndSupportValidator(
      subject: subject.text.trim(),
      message: message.text.trim(),
      email: email.text.trim(),
    );

    if (isValid) {
      Get.to(
        CommonSuccessView(
          successSvgPath: Assets.messageSuccess,
          title: TranslationKeys.messageSubmitSuccess.tr,
          subtitle:
              'Lorem ipsum dolor sit amet consectetur. Facilisis augue purus vitae eu tortor viverra. Aliquam.',
          redirectionViewPath: '',
        ),
      );
    } else {
      Utils.toastMessage(message: Validator.instance.error);
    }
  }

  ///delete account api
  Future<void> deleteAccountApi() async {
    try {
      apiHelper
          .postApi(ApiEndPoints.deleteAccount, null)
          .apiResponse(
            (response) {
              if (response.success == true) {
                LocalStorage.instance.removeAllValue();
                Get.to(
                  () => CommonSuccessView(
                    successSvgPath: Assets.deleteAccount,
                    title: TranslationKeys.accountDeleted.tr,
                    subtitle:
                        'Lorem ipsum dolor sit amet consectetur. Adipiscing maecenas netus non at urna dictum.',
                    redirectionViewPath: Routes.signUpView,
                  ),
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('deleteAccountApi Error ${e.toString()} and line number $s');
      Utils.toastMessage(message: e.toString());
    }
  }

  ///delete account api
  Future<void> logOutApi() async {
    try {
      apiHelper
          .postApi(ApiEndPoints.logOut, null)
          .apiResponse(
            (response) {
              if (response.success == true) {
                Get.offAllNamed(Routes.loginView);
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('logOutApi Error ${e.toString()} and line number $s');
      Utils.toastMessage(message: e.toString());
    }
  }
}
