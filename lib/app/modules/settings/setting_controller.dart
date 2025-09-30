import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/constants.dart';

import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../common/widgets/common_success_view.dart';
import '../../data/values/assets.dart';
import '../../data/values/internationalization/translation_keys.dart';
import '../../routes/app_pages.dart';

class SettingController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  final subject = TextEditingController();
  final message = TextEditingController();

  /// used to clear the contact us fields.
  void clearContactUsFields() {
    subject.clear();
    message.clear();
  }

  /// contact us validator.
  void contactUsValidator() {
    final isValid = Validator.instance.contactAndSupportValidator(
      subject: subject.text.trim(),
      message: message.text.trim(),
    );

    if (isValid) {
      contactUsApi();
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

  ///logout account api
  Future<void> logOutApi() async {
    try {
      apiHelper
          .postApi(ApiEndPoints.logOut, null)
          .apiResponse(
            (response) {
              if (response.success == true) {
                LocalStorage.instance.removeValue(keyName: Constants.isLogin);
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

  ///Contact us api
  Future<void> contactUsApi() async {
    try {
      final body = {
        "subject": subject.text.trim(),
        "message": message.text.trim(),
      };
      apiHelper
          .postApi(ApiEndPoints.contactUS, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                Get.to(
                  () => CommonSuccessView(
                    successSvgPath: Assets.messageSuccess,
                    title: TranslationKeys.messageSubmitSuccess.tr,
                    subtitle:
                        'Lorem ipsum dolor sit amet consectetur. Facilisis augue purus vitae eu tortor viverra. Aliquam.',
                    redirectionViewPath: '',
                  ),
                );
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint('contactUsApi Error ${e.toString()} and line number $s');
      Utils.toastMessage(message: e.toString());
    }
  }

  ///changeNotification us api
  Future<void> changeNotification({
    required int notificationEnable,
    required DashBoardController controller,
  }) async {
    try {
      final body = {"isNotification": notificationEnable};
      apiHelper
          .postApi(ApiEndPoints.changeNotification, body)
          .apiResponse(
            (response) {
              if (response.success == true) {
                controller.enableNotification.value = notificationEnable == 1;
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
      debugPrint('changeNotification Error ${e.toString()} and line number $s');
      Utils.toastMessage(message: e.toString());
    }
  }
}
