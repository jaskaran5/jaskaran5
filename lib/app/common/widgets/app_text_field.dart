import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../data/values/styles/dimens.dart';
import 'app_text.dart';

class AppTextField extends StatefulWidget {
  final Function()? onTapSuffix, onTapPrefix, onTap;
  final Function(String value)? onChange;
  final Function()? onEditingComplete;
  final bool? isReadOnly;
  final bool showInfoButton;
  final bool? autoFocus;
  final bool? isObscure;
  final bool showCounterText;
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
    this.showCounterText = false,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleTextChange);
    super.dispose();
  }

  void _handleTextChange() {
    if (widget.showCounterText) {
      setState(() {}); // Rebuild on text change to update counter
    }
  }

  static OutlineInputBorder border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimens.twelve),
    borderSide: BorderSide(color: AppColors.color313136, width: Dimens.one),
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.width,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null &&
            widget.labelText?.isNotEmpty == true) ...[
          Padding(
            padding: Dimens.edgeInsets0.copyWith(left: Dimens.five),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: widget.labelText.toString(),
                  style: context.textTheme.labelMedium?.copyWith(
                    fontSize: Dimens.thirteen,
                  ),
                  textAlign: TextAlign.left,
                  maxLines: 1,
                ),
                if (widget.showInfoButton)
                  InkWell(
                    onTap: widget.onTapInfo,
                    child: Icon(
                      Icons.info_outline,
                      color: AppColors.colorWhite,
                      size: Dimens.nineteen,
                    ),
                  ),
              ],
            ),
          ),
        ],
        Flexible(
          child: TextField(
            focusNode: widget.textFieldFocus,
            inputFormatters: widget.textInputFormatter,
            textCapitalization: widget.textCapitalization,
            onTap: widget.onTap,
            cursorWidth: Dimens.one,
            readOnly: widget.isReadOnly ?? false,
            autofocus: widget.autoFocus ?? false,
            maxLines: widget.maxLines ?? 1,
            onEditingComplete: widget.onEditingComplete,
            minLines: widget.minLines,
            maxLength: widget.maxLength == 0 ? null : widget.maxLength ?? 35,
            textAlign: TextAlign.start,
            obscureText: widget.isObscure ?? false,
            controller: widget.controller,
            keyboardType: widget.inputType,
            onChanged: widget.onChange,
            obscuringCharacter: '*',
            style:
                widget.inputTextStyle ??
                TextStyle(
                  fontSize: Dimens.fourteen,
                  fontWeight: FontWeight.w600,
                  color: AppColors.colorWhite,
                  fontFamily: Constants.primaryFontFamily,
                ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              suffixIcon: widget.suffixIcon,
              prefixIcon: widget.prefixIcon,
              prefix: widget.prefix,
              hintStyle: TextStyle(
                color: widget.hintTextColor ?? AppColors.colorA2A2A2,
                fontWeight: FontWeight.w500,
                fontSize: widget.hintTextSize ?? Dimens.fourteen,
                fontFamily: Constants.primaryFontFamily,
              ),
              filled: true,
              fillColor: widget.fillColor ?? AppColors.color1C1C20,
              hintText: widget.text ?? '',
              counterText: widget.showCounterText
                  ? '${widget.controller.text.length}/${widget.maxLength ?? 35}'
                  : '',
              enabled: true,
              contentPadding: widget.padding ?? Dimens.edgeInsetsSH14V15,
              border: border,
              enabledBorder: border,
              counterStyle: TextStyle(
                color: AppColors.colorWhite,
                fontSize: Dimens.fourteen,
                fontWeight: FontWeight.w500,
                fontFamily: Constants.primaryFontFamily,
              ),
              disabledBorder: border,
              errorBorder: border,
              focusedBorder: border.copyWith(
                borderSide: BorderSide(
                  color: AppColors.colorWhite,
                  width: Dimens.one,
                ),
              ),
              focusedErrorBorder: border,
              constraints:
                  widget.textFieldWidth != null && widget.texFieldHeight != null
                  ? BoxConstraints(
                      maxWidth: widget.textFieldWidth!,
                      maxHeight: widget.texFieldHeight!,
                    )
                  : null,
            ),
          ),
        ),
      ],
    ),
  );
}
