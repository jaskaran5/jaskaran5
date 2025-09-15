import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/common/internationalization/translation_keys.dart';
import 'package:gate_01/app/common/widgets/app_text.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:gate_01/app/data/values/enum.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

class BottomNavBarView extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabTapped;

  const BottomNavBarView(this.selectedIndex, this.onTabTapped, {super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: Dimens.edgeInsets20,
        decoration: BoxDecoration(
          color: AppColors.color121214,
          border: Border(
            top: BorderSide(color: AppColors.color26272C, width: Dimens.one),
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Dimens.forty),
            topRight: Radius.circular(Dimens.forty),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .2),
              offset: Offset(-6, 0),
              blurRadius: Dimens.twentyEight,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(
              svg: Assets.homeSvg,
              label: TranslationKeys.home.tr,
              index: 0,
            ),
            _navItem(svg: Assets.map, label: TranslationKeys.map.tr, index: 1),
            _navItem(
              svg: Assets.heart,
              label: TranslationKeys.likes.tr,
              index: 2,
            ),
            _navItem(
              svg: Assets.setting,
              label: TranslationKeys.settings.tr,
              index: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required String svg,
    required String label,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onTabTapped(index),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Dimens.five,
        children: [
          SvgPicture.asset(
            isSelected ? svg.selectedSvg(index) : svg,
            height: Dimens.twentySix,
            width: Dimens.twentySix,
          ),
          if (label.isNotEmpty && isSelected)
            AppText(
              text: label,
              fontWeight: FontWeight.w600,
              color: AppColors.colorD6FF41,
              maxLines: 1,
            ),
        ],
      ),
    );
  }
}
