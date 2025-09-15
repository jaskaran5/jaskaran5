import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gate_01/app/data/values/constants.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../data/values/styles/dimens.dart';
import 'app_text.dart';

class AppTextField extends StatelessWidget {
  final Function()? onTapSuffix, onTapPrefix, onTap;
  final Function(String)? onChange;
  final Function()? onEditingComplete;
  final bool? isReadOnly;
  final bool showInfoButton;
  final bool? autoFocus;
  final bool? isObscure;
  final int? maxLines;
  final int? minLines;
  final TextEditingController controller;
  final TextInputType inputType;
  final String? text;
  final String? labelText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Widget? prefix;

  final double? borderRadius, texFieldHeight, hintTextSize, textFieldWidth;
  final Color? fillColor, hintTextColor;
  final int? maxLength;
  final EdgeInsetsGeometry? padding;
  final FocusNode? textFieldFocus;
  final TextStyle? inputTextStyle;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? textInputFormatter;
  final double? width;
  final Function()? onTapInfo;

  const AppTextField({
    super.key,
    this.onTap,
    this.prefix,
    this.isReadOnly,
    this.showInfoButton = false,
    this.isObscure,
    this.maxLines,
    this.onEditingComplete,
    required this.controller,
    this.inputType = TextInputType.text,
    this.text,
    this.suffixIcon,
    this.prefixIcon,
    this.onChange,
    this.autoFocus,
    this.labelText,
    this.onTapSuffix,
    this.onTapPrefix,
    this.borderRadius,
    this.fillColor,
    this.maxLength,
    this.texFieldHeight,
    this.textFieldWidth,
    this.hintTextSize,
    this.hintTextColor,
    this.minLines,
    this.padding,
    this.textFieldFocus,
    this.inputTextStyle,
    this.textCapitalization = TextCapitalization.none,
    this.textInputFormatter,
    this.width,
    this.onTapInfo,
  });

  static OutlineInputBorder border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimens.twelve),
    borderSide: BorderSide(color: AppColors.color313136, width: Dimens.one),
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Dimens.eight,
      children: [
        if (labelText != null && labelText?.isNotEmpty == true) ...[
          Padding(
            padding: Dimens.edgeInsets0.copyWith(left: Dimens.five),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Dimens.six,
              children: [
                AppText(
                  text: labelText.toString(),
                  style: context.textTheme.labelMedium?.copyWith(
                    fontSize: Dimens.thirteen,
                  ),
                  textAlign: TextAlign.left,
                  maxLines: 1,
                ),
                if (showInfoButton)
                  InkWell(
                    onTap: onTapInfo,
                    child: Icon(
                      Icons.info_outline,
                      color: context.textTheme.labelMedium!.color!.withValues(
                        alpha: .50,
                      ),
                      size: Dimens.nineteen,
                    ),
                  ),
              ],
            ),
          ),
        ],
        Flexible(
          child: TextField(
            focusNode: textFieldFocus,
            inputFormatters: textInputFormatter,
            textCapitalization: textCapitalization,
            onTap: onTap,
            cursorWidth: Dimens.one,
            readOnly: isReadOnly ?? false,
            autofocus: autoFocus ?? false,
            maxLines: maxLines ?? 1,
            onEditingComplete: onEditingComplete,
            minLines: minLines,
            maxLength: maxLength == 0 ? null : maxLength ?? 35,
            textAlign: TextAlign.start,
            obscureText: isObscure ?? false,
            controller: controller,
            keyboardType: inputType,
            onChanged: onChange,
            obscuringCharacter: '*',
            style:
                inputTextStyle ??
                TextStyle(
                  fontSize: Dimens.fourteen,
                  fontWeight: FontWeight.w600,
                  color: AppColors.colorWhite,
                  fontFamily: Constants.primaryFontFamily,
                ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              prefix: prefix,
              hintStyle: TextStyle(
                color: AppColors.colorAEB4BE,
                fontWeight: FontWeight.w500,
                fontSize: Dimens.fourteen,
                fontFamily: Constants.primaryFontFamily,
              ),
              filled: true,
              fillColor: fillColor ?? AppColors.color1C1C20,
              hintText: text ?? '',
              counterText: '',
              enabled: true,
              contentPadding: padding ?? Dimens.edgeInsetsSH14V15,
              border: border,
              enabledBorder: border,

              disabledBorder: border,
              errorBorder: border,
              focusedBorder: border.copyWith(
                borderSide: BorderSide(
                  color: AppColors.colorWhite,
                  width: Dimens.one,
                ),
              ),
              focusedErrorBorder: border,
              constraints: textFieldWidth != null && texFieldHeight != null
                  ? BoxConstraints(
                      minWidth: textFieldWidth!,
                      minHeight: texFieldHeight!,
                    )
                  : null,
            ),
          ),
        ),
      ],
    ),
  );
}
