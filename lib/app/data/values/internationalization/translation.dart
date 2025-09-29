import 'dart:ui';

import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation_de.dart';
import 'package:Gate01/app/data/values/internationalization/translation_en.dart';
import 'package:Gate01/app/data/values/internationalization/translation_fr.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:get/get.dart';

import '../assets.dart';
import 'language_model.dart';

class AppTranslations extends Translations {
  /// List of locales used in the application
  static const listOfLocales = <Locale>[
    Locale('en', 'US'),
    Locale('fr', 'FR'),
    Locale('de', 'DE'),
  ];

  /// language list.
  static final List<LanguageModel> languageList = [
    LanguageModel(flag: Assets.flagFrance, label: 'French', code: 'fr'),
    LanguageModel(flag: Assets.flagGermn, label: 'German', code: 'de'),
    LanguageModel(flag: Assets.flagUs, label: 'English', code: 'en'),
  ];

  /// used to update the language code .
  static void changeLanguage({required String languageCode}) {
    Get.updateLocale(Locale(languageCode));
    LocalStorage.instance.write(
      keyName: Constants.selectedLanguage,
      value: languageCode,
    );
  }

  /// used to get the language.
  static LanguageModel? getSelectedLanguage() {
    final selectedLang = LocalStorage.instance.getValue<String?>(
      keyName: Constants.selectedLanguage,
    );
    return languageList.firstWhereOrNull(
      (element) => element.code == selectedLang,
    );
  }

  /// used to get the local.
  static Locale? getSelectedLocal() {
    final selectedLang = LocalStorage.instance.getValue<String?>(
      keyName: Constants.selectedLanguage,
    );
    if (selectedLang != null) {
      if (selectedLang.toLowerCase() == 'en') {
        return Locale('en', 'US');
      } else if (selectedLang.toLowerCase() == 'fr') {
        return Locale('fr', 'FR');
      } else if (selectedLang.toLowerCase() == 'de') {
        return Locale('de', 'DE');
      }
    }
    return null;
  }

  @override
  Map<String, Map<String, String>> get keys => {'en': en, 'fr': fr, 'de': de};
}
