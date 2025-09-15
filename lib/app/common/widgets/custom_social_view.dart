import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';

class CustomSocialView extends StatelessWidget {
  const CustomSocialView({
    super.key,
    required this.assetImage,
    this.assetHeight,
    this.assetWidth,
    required this.onTap,
    this.padding,
  });
  final String assetImage;
  final EdgeInsets? padding;
  final double? assetHeight;
  final double? assetWidth;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? Dimens.edgeInsets14,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.colorWhite.withValues(alpha: .06),
            width: Dimens.one,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            assetImage,
            height: assetHeight ?? Dimens.twentyFour,
            alignment: Alignment.center,
            width: assetWidth ?? Dimens.twentyFour,
            colorFilter: ColorFilter.mode(
              AppColors.colorWhite,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
