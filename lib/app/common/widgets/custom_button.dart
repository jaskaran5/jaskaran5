import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../data/values/styles/dimens.dart';
import 'app_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonTitle,
    this.backgroundColor,
    this.borderColor,
    this.buttonWidth,
    this.buttonHeight,
    required this.onTapButton,
    this.isDisable = false,
    this.isLoading = false,
    this.buttonPadding,
    this.buttonTextColor,
    this.buttonTextSize,
    this.borderRadius,
    this.child,
    this.buttonTextWeight,
    this.borderWidth,
  });

  final String? buttonTitle;
  final Color? backgroundColor, borderColor, buttonTextColor;
  final double? buttonWidth, buttonTextSize;
  final double? buttonHeight, borderRadius, borderWidth;
  final VoidCallback? onTapButton;
  final bool isDisable, isLoading;
  final Widget? child;
  final FontWeight? buttonTextWeight;
  final EdgeInsetsGeometry? buttonPadding;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: isDisable != true
        ? () {
            if (onTapButton != null && isLoading != true) {
              onTapButton!();
            }
          }
        : null,
    child: Container(
      height: buttonHeight ?? Dimens.fiftyFour,
      width: buttonWidth ?? Get.width,
      alignment: Alignment.center,
      padding: buttonPadding ?? Dimens.edgeInsetsSH24V10,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.colorD6FF41,
        borderRadius: BorderRadius.circular(borderRadius ?? Dimens.twelve),
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderWidth ?? Dimens.one,
        ),
      ),
      child: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : (child ??
                  AppText(
                    text: buttonTitle ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: buttonTextSize ?? Dimens.sixteen,
                      color: buttonTextColor ?? AppColors.color070C0F,
                      fontWeight: buttonTextWeight ?? FontWeight.w700,
                      fontFamily: Constants.primaryFontFamily,
                    ),
                    maxLines: 1,
                  )),
      ),
    ),
  );
}
