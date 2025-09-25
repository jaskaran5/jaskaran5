import 'package:Gate01/app/data/values/assets.dart';

extension SvgSelectedExtension on String {
  String selectedSvg(int index) {
    switch (index) {
      case 0:
        return Assets.selectedHome;
      case 1:
        return Assets.selectedMap;
      case 2:
        return Assets.selectedHeart;
      case 3:
        return Assets.selectedSetting;
      default:
        return this;
    }
  }
}

enum SocialLoginType { google, apple, facebook }

enum GenderList { male, female, other }
