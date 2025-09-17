import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/common/internationalization/translation_keys.dart';
import 'package:gate_01/app/common/widgets/app_text.dart';
import 'package:gate_01/app/common/widgets/custom_cache_network_image.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

class CustomMapViewTile extends StatelessWidget {
  const CustomMapViewTile({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final String image, title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.edgeInsets12,
      decoration: BoxDecoration(
        color: AppColors.color0E0E10,
        borderRadius: BorderRadius.circular(Dimens.fourteen),
        boxShadow: [
          BoxShadow(
            color: AppColors.colorWhite.withValues(alpha: .12),
            offset: Offset(0, 4),
            blurRadius: Dimens.twenty,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Dimens.twelve,
        children: [
          CustomCacheNetworkImage(
            img: image,
            size: Dimens.ninety,
            imageRadius: Dimens.ten,
            width: Dimens.hundredFive,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Dimens.four,
              children: [
                AppText(
                  text: title,
                  fontSize: Dimens.sixteen,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                ),
                AppText(
                  text: subTitle,
                  fontSize: Dimens.twelve,
                  fontWeight: FontWeight.w500,
                  color: AppColors.colorWhite.withValues(alpha: .6),
                  maxLines: 3,
                ),
                Dimens.boxH2,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Dimens.two,
                  children: [
                    AppText(
                      text: TranslationKeys.viewDetail.tr,
                      maxLines: 1,
                      fontWeight: FontWeight.w500,
                      color: AppColors.colorE56717,
                    ),
                    Transform.rotate(
                      angle: math.pi / 2,
                      child: SvgPicture.asset(
                        Assets.arrowUpward,
                        height: Dimens.eighteen,
                        colorFilter: ColorFilter.mode(
                          AppColors.colorE56717,
                          BlendMode.srcIn,
                        ),
                        width: Dimens.eighteen,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
