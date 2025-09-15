import 'package:flutter/material.dart';
import 'package:gate_01/app/data/values/constants.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';

import '../../data/values/styles/dimens.dart';

class AppText extends StatelessWidget {
  final String text;
  final bool? capitalise;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final TextStyle? style;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? height;
  final Color? color;

  const AppText({
    super.key,
    required this.text,
    this.maxLines,
    this.height,
    this.textAlign,
    this.capitalise,
    this.overflow,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      capitalise != null && capitalise!
          ? text.toString().toUpperCase()
          : text.toString(),
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : overflow,
      textAlign: textAlign ?? TextAlign.center,
      style:
          style ??
          TextStyle(
            height: height ?? 1.0,
            fontWeight: fontWeight ?? FontWeight.w400,
            fontSize: fontSize ?? Dimens.fourteen,
            color: color ?? AppColors.colorWhite,
            fontFamily: Constants.primaryFontFamily,
          ),
    );
  }
}
