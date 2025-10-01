import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../data/values/constants.dart';
import '../../data/values/styles/dimens.dart';

class CustomDropDown<T> extends StatelessWidget {
  final ValueChanged<dynamic>? onChanged;
  final List<T>? items;
  final String? title;
  final double? textSize;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final Widget? dropDownButton;
  final Color? color;
  final Color? baseColor;
  final Color? textColor;
  final DropdownButtonProps? dropDownButtonProps;
  final DropdownSearchPopupItemBuilder<dynamic> itemBuilder;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? textPadding;
  final bool? enableHeading;
  final bool? isSelected;
  final TextStyle? hintTextStyle;
  final TextStyle? baseTextStyle;
  final T? selectedItem;
  final double? maxHeight;
  final double? minHeight;
  final InputDecoration? dropdownSearchDecoration;
  final Widget? prefix, suffix;
  final ScrollPhysics itemBuilderPhysics;
  final bool? Function()? onTap;

  const CustomDropDown({
    super.key,
    required this.selectedItem,
    required this.onChanged,
    required this.items,
    this.dropDownButton,
    this.dropDownButtonProps,
    this.title,
    this.margin,
    this.textSize,
    this.fontWeight,
    this.color,
    this.textColor,
    this.height,
    this.width,
    this.padding,
    this.textPadding,
    this.enableHeading,
    this.hintTextStyle,
    required this.itemBuilder,
    this.maxHeight,
    this.baseColor,
    this.baseTextStyle,
    this.isSelected,
    this.dropdownSearchDecoration,
    this.prefix,
    this.itemBuilderPhysics = const NeverScrollableScrollPhysics(),
    this.minHeight,
    this.suffix,
    this.onTap,
  });

  static OutlineInputBorder border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Dimens.twelve),
    borderSide: BorderSide(color: AppColors.color313136, width: Dimens.one),
  );

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: SizedBox(
        width: width ?? Get.width,
        child: DropdownSearch<T>(
          mode: Mode.form,
          decoratorProps: DropDownDecoratorProps(
            baseStyle:
                baseTextStyle ??
                TextStyle(
                  fontSize: Dimens.fourteen,
                  fontWeight: FontWeight.w600,
                  color: AppColors.colorWhite,
                  fontFamily: Constants.primaryFontFamily,
                ),
            textAlign: TextAlign.start,
            decoration:
                dropdownSearchDecoration ??
                InputDecoration(
                  prefixIcon: prefix,
                  suffixIcon: suffix,
                  border: border,
                  enabledBorder: border,
                  filled: true,
                  fillColor: AppColors.color1C1C20,
                  disabledBorder: border,
                  errorBorder: border,
                  focusedBorder: border,
                  focusedErrorBorder: border,
                  hintMaxLines: 1,
                  contentPadding: Dimens.edgeInsetsSH14V15,
                  hintStyle: TextStyle(
                    color: AppColors.colorAEB4BE,
                    fontWeight: FontWeight.w500,
                    fontSize: Dimens.fourteen,
                    fontFamily: Constants.primaryFontFamily,
                  ),
                  hintText: title,
                ),
          ),
          popupProps: PopupProps.menu(
            itemBuilder: (context, item, isDisabled, isSelected) {
              final bool isSelectedItem =
                  selectedItem != null && selectedItem == item;
              return itemBuilder(context, item, isDisabled, isSelectedItem);
            },
            listViewProps: ListViewProps(physics: itemBuilderPhysics),
            fit: FlexFit.tight,
            constraints: BoxConstraints(
              minHeight: minHeight ?? 0.0,
              maxHeight: (items?.length ?? 0) < 5
                  ? (items?.length ?? 0) * Dimens.fortyFour
                  : maxHeight ?? Dimens.twoHundredFifty + Dimens.ten,
            ),
            menuProps: MenuProps(
              backgroundColor: AppColors.color1C1C20,
              shape: border,
              color: AppColors.color1C1C20,
              // Set menu alignment to bottomLeft to force dropdown only downward
              align: MenuAlign.bottomStart,
              // Remove margin to avoid vertical shift
              margin: Dimens.edgeInsets0.copyWith(top: Dimens.five),
            ),
          ),
          onChanged: onChanged,
          onBeforePopupOpening: (selectItem) async {
            Get.focusScope?.unfocus();
            return onTap != null ? onTap!() ?? true : true;
          },
          items: (filter, loadProps) {
            return items ?? [];
          },
          suffixProps: DropdownSuffixProps(
            dropdownButtonProps: DropdownButtonProps(
              iconClosed: Padding(
                padding: Dimens.edgeInsets0.copyWith(right: Dimens.fourteen),
                child: SvgPicture.asset(
                  Assets.arrowDown,
                  height: Dimens.twentyFour,
                  width: Dimens.twentyFour,
                  colorFilter: ColorFilter.mode(
                    AppColors.colorWhite,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              isSelected:
                  selectedItem != null && items?.contains(selectedItem) == true,
              iconOpened: Padding(
                padding: Dimens.edgeInsets0.copyWith(right: Dimens.fourteen),
                child: SvgPicture.asset(
                  Assets.arrowDown,
                  height: Dimens.twentyFour,
                  width: Dimens.twentyFour,
                  colorFilter: ColorFilter.mode(
                    AppColors.colorWhite,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              iconSize: Dimens.twentyFour,
            ),
          ),
          selectedItem: selectedItem,
          itemAsString: (item) {
            return item.toString();
          },
        ),
      ),
    );
  }
}
