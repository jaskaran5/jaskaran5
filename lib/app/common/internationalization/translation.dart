import 'dart:ui';

import 'package:gate_01/app/common/internationalization/translation_de.dart';
import 'package:gate_01/app/common/internationalization/translation_en.dart';
import 'package:gate_01/app/common/internationalization/translation_fr.dart';
import 'package:get/get.dart';

import '../../data/values/assets.dart';
import 'language_model.dart';

class AppTranslations extends Translations {
  /// List of locales used in the application
  static const listOfLocales = <Locale>[
    Locale('en', 'US'),
    Locale('fr', 'FR'),
    Locale('de', 'DE'),
  ];

   static LanguageModel defaultLanguage = AppTranslations.languageList.firstWhere(
    (element) => element.label == 'English',
  );

  /// language list.
  static final List<LanguageModel> languageList = [
    LanguageModel(flag: Assets.flagFrance, label: 'French', code: 'fr'),
    LanguageModel(flag: Assets.flagGermn, label: 'German', code: 'de'),
    LanguageModel(flag: Assets.flagUs, label: 'English', code: 'en'),
  ];

  /// used to update the language code .
  static void changeLanguage({required String languageCode}) {
    Get.updateLocale(Locale(languageCode));
  }

  @override
  Map<String, Map<String, String>> get keys => {'en': en, 'fr': fr, 'de': de};
}
