import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:get/get.dart';

import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';
import 'app_text.dart';

class CustomAppbarWidget extends PreferredSize {
  final String? title;
  final Color? backgroundColor, backButtonColor, textColor;
  final TextStyle? textStyle;
  final List<Widget>? actions;
  final Function()? onActionButtonTap, onBackPress;
  final double? actionButtonWidth;
  final Widget? titleWidget, leading, bottom;
  final bool showBackButton;
  final bool centerTitle;
  final double? titleSize;
  final double? elevation;
  final Color? elevationColor;

  final bool? isLeading;
  final Function? onClickOnAnalytics;
  final double? leadingWidth;
  final double? toolbarHeight;
  final double? appBarTitlePadding;

  final SystemUiOverlayStyle? systemOverlayStyle;

  CustomAppbarWidget({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.toolbarHeight,
    this.showBackButton = true,
    this.onBackPress,
    this.elevation,
    this.backgroundColor,
    this.backButtonColor = AppColors.colorWhite,
    this.textColor,
    this.textStyle,
    this.actions,
    this.appBarTitlePadding,
    this.onActionButtonTap,
    this.actionButtonWidth = 100,
    this.bottom,
    this.centerTitle = true,
    this.titleSize,
    this.isLeading,
    this.elevationColor,
    this.onClickOnAnalytics,
    this.leadingWidth,
    this.systemOverlayStyle,
  }) : super(
         child: const SizedBox.shrink(),
         preferredSize: Size.fromHeight(
           bottom == null
               ? toolbarHeight ?? Dimens.hundred
               : toolbarHeight ?? Dimens.hundred,
         ),
       );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: Dimens.edgeInsets14,
        color: backgroundColor ?? AppColors.color121214,
        child: titleWidget ?? Row(
                mainAxisSize: centerTitle != true
                    ? MainAxisSize.min
                    : MainAxisSize.max,
                spacing: actions != null ? 0.0 : Dimens.fifty,
                mainAxisAlignment: actions != null
                    ? MainAxisAlignment.spaceBetween
                    : showBackButton != true
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  if (showBackButton)
                    InkWell(
                      onTap:
                          onBackPress ??
                          () {
                            Get.back();
                          },
                      child: SvgPicture.asset(
                        Assets.back,
                        height: Dimens.fortyOne,
                        width: Dimens.fortyOne,
                      ),
                    ),

                  Padding(
                    padding: centerTitle
                        ? Dimens.edgeInsets0.copyWith(left: Dimens.twenty)
                        : Dimens.edgeInsets0,
                    child: AppText(
                      text: title ?? '',
                      fontWeight: FontWeight.w700,
                      fontSize: Dimens.twenty,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  if (actions != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: actions ?? [Dimens.box0],
                    ),
                ],
              ),
      ),
    );
  }
}
