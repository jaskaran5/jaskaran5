import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/assets.dart';

import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';
import 'app_text.dart';

class CustomPropertySelectTile extends StatelessWidget {
  const CustomPropertySelectTile({
    super.key,
    required this.title,
    this.image,
    this.isSelected = false,
    this.isFromLocation = false,
    this.onRemove,
    this.showImage = true,
  });
  final String? title, image;
  final bool isSelected;
  final bool isFromLocation;
  final bool showImage;
  final Function(String id)? onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.edgeInsets14,
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.colorD6FF41
            : isFromLocation
            ? AppColors.colorD6FF41.withValues(alpha: .06)
            : AppColors.colorWhite.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(Dimens.fifty),
        border: Border.all(
          color: isFromLocation
              ? AppColors.colorD6FF41.withValues(alpha: .08)
              : AppColors.colorWhite.withValues(alpha: .06),
          width: Dimens.one,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Dimens.six,
        children: [
          isSelected
              ? SvgPicture.asset(Assets.check)
              : showImage
              ? Image.network(
                  image ?? '',
                  height: Dimens.sixteen,
                  width: Dimens.sixteen,
                )
              : Dimens.box0,
          AppText(
            text: title ?? '',
            fontWeight: isSelected || isFromLocation
                ? FontWeight.w600
                : FontWeight.w500,

            maxLines: 1,
            color: isSelected
                ? AppColors.color121214
                : isFromLocation
                ? AppColors.colorD6FF41
                : AppColors.colorC1C1C1,
          ),
          if (isFromLocation)
            InkWell(
              onTap: () {
                onRemove!(title ?? '');
              },
              child: Icon(
                Icons.clear,
                size: Dimens.eighteen,
                color: AppColors.colorD6FF41,
              ),
            ),
        ],
      ),
    );
  }
}
