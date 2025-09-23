import 'package:Gate01/app/data/values/utils.dart';
import 'package:Gate01/app/data/values/validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../common/widgets/common_success_view.dart';
import '../../data/values/assets.dart';
import '../../data/values/internationalization/translation.dart';
import '../../data/values/internationalization/translation_keys.dart';

class SettingController extends GetxController {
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
}
