import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/common/widgets/app_text.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';

class SettingTile extends StatelessWidget {
  const SettingTile({
    super.key,
    required this.assetName,
    required this.title,
    required this.subTitle,
    this.toggleValue,
    this.onTap,
    this.onToggleChange,
  });
  final String assetName;
  final String title;
  final String subTitle;
  final bool? toggleValue;
  final Function()? onTap;
  final Function(bool value)? onToggleChange;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: Dimens.edgeInsets16,
        decoration: BoxDecoration(
          color: AppColors.color1C1C20,
          borderRadius: BorderRadius.circular(Dimens.twelve),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .06),
              blurRadius: Dimens.eighteen,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Dimens.twelve,
          children: [
            SvgPicture.asset(
              assetName,
              height: Dimens.twentySix,
              width: Dimens.twentySix,
            ),
            Expanded(
              child: Column(
                spacing: Dimens.four,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                    textAlign: TextAlign.start,
                  ),
                  AppText(
                    text: subTitle,
                    fontSize: Dimens.twelve,
                    textAlign: TextAlign.start,
                    color: AppColors.colorAEB4BE,
                  ),
                ],
              ),
            ),
            toggleValue != null
                ? Transform.scale(
                    scale: 0.8,
                    child: CupertinoSwitch(
                      value: toggleValue ?? false,
                      onChanged: onToggleChange,
                      thumbColor: AppColors.colorD6FF41,
                      inactiveThumbColor: AppColors.colorWhite,
                      inactiveTrackColor: AppColors.color313136,
                      activeTrackColor: AppColors.colorD6FF41.withValues(
                        alpha: .28,
                      ),
                    ),
                  )
                : Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: Dimens.twenty,
                    color: AppColors.colorWhite.withValues(alpha: .3),
                  ),
          ],
        ),
      ),
    );
  }
}
