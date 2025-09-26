import 'package:Gate01/app/modules/auth/onboard/onboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

import '../../../data/values/internationalization/translation.dart';

class ChangeLanguageView extends GetView<OnBoardController> {
  const ChangeLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: TranslationKeys.changeLanguage.tr),
      body: SafeArea(
        child: Padding(
          padding: Dimens.edgeInsets20,
          child: Column(
            spacing: Dimens.twentyFour,
            children: AppTranslations.languageList
                .map(
                  (e) => Obx(() {
                    return GestureDetector(
                      onTap: () {
                        controller.selectedLanguage.value = e;
                        AppTranslations.changeLanguage(languageCode: e.code);
                      },
                      child: item(
                        title: e.label,
                        isSelected:
                            controller.selectedLanguage.value.code == e.code,
                        image: e.flag,
                      ),
                    );
                  }),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  /// used for select language.
  Container item({
    required String title,
    required bool isSelected,
    required String image,
  }) {
    return Container(
      padding: Dimens.edgeInsetsSH14V15,
      decoration: BoxDecoration(
        color: AppColors.color1C1C20,
        borderRadius: BorderRadius.circular(Dimens.twelve),
        border: Border.all(
          color: AppColors.color313136.withValues(alpha: .1),
          width: Dimens.one,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: Dimens.ten,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Dimens.fifteen,
              children: [
                CustomCacheNetworkImage(
                  img: image,
                  isSvg: true,
                  size: Dimens.fortyFour,
                  imageRadius: Dimens.fortyFour,
                ),
                AppText(
                  text: title,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          SvgPicture.asset(
            isSelected ? Assets.seletedRadio : Assets.unSelectedRadio,
            height: Dimens.twenty,
            width: Dimens.twenty,
          ),
        ],
      ),
    );
  }
}
