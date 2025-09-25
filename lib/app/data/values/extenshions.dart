import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:get/get.dart';

import 'enum.dart';

extension CaptalizeWord on String {
  String capitalizeEachWord(String text) {
    return text
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }
}

extension GenderListExtenshion on GenderList {
  String get genderName {
    switch (this) {
      case GenderList.male:
        return TranslationKeys.male.tr;
      case GenderList.female:
        return TranslationKeys.female.tr;
      case GenderList.other:
        return TranslationKeys.other.tr;
    }
  }
}
