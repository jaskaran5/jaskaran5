import 'package:Gate01/app/common/widgets/custom_button.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../data/values/styles/app_colors.dart';
import 'app_text.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    required this.title,
    required this.subTitle,
    required this.svgPath,
    required this.actionButtonTitle,
    required this.onTapSuccess,
  });

  final String title, subTitle, svgPath, actionButtonTitle;
  final VoidCallback? onTapSuccess;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.only(
        topLeft: Radius.circular(Dimens.thirtyTwo),
        topRight: Radius.circular(Dimens.thirtyTwo),
      ),

      child: Padding(
        padding: Dimens.edgeInsets20.copyWith(top: Dimens.forty),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: Dimens.oneHundredFifty,
              width: Dimens.oneHundredFifty,
              padding: Dimens.edgeInsets24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.colorD6FF41.withValues(alpha: .06),
                    blurRadius: Dimens.twenty,
                  ),
                  BoxShadow(
                    color: AppColors.colorD6FF41.withValues(alpha: .08),
                    blurRadius: Dimens.twenty,
                  ),
                ],
              ),
              child: SvgPicture.asset(
                svgPath,
                height: Dimens.seventy,
                width: Dimens.seventy,
              ),
            ),
            Dimens.boxH34,
            AppText(
              text: title,
              fontSize: Dimens.thirty,
              fontWeight: FontWeight.w700,
              maxLines: 1,
            ),
            Dimens.boxH16,
            AppText(
              text: subTitle,
              fontSize: Dimens.sixteen,
              fontWeight: FontWeight.w500,
              color: AppColors.colorA2A2A2,
            ),
            Dimens.boxH34,
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Dimens.twelve,
              children: [
                Expanded(
                  child: CustomButton(
                    backgroundColor: AppColors.colorWhite.withValues(
                      alpha: .08,
                    ),
                    borderColor: AppColors.colorWhite.withValues(alpha: .08),
                    borderWidth: Dimens.two,
                    buttonTitle: TranslationKeys.notNow.tr,
                    buttonTextColor: AppColors.colorWhite,
                    onTapButton: () {
                      Get.back();
                    },
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    buttonTitle: actionButtonTitle,
                    onTapButton: onTapSuccess,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
