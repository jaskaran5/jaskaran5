import 'package:flutter/material.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';

import 'app_text.dart';

class CustomToggleButton extends StatefulWidget {
  final bool isSqftSelected;
  final ValueChanged<bool> onToggle;

  const CustomToggleButton({
    super.key,
    required this.isSqftSelected,
    required this.onToggle,
  });

  @override
  CustomToggleButtonState createState() => CustomToggleButtonState();
}

class CustomToggleButtonState extends State<CustomToggleButton> {
  void _toggle(bool selectedSqft) {
    widget.onToggle(selectedSqft);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Dimens.fortyFour,
      decoration: BoxDecoration(
        color: AppColors.colorWhite.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(Dimens.fifty),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _toggle(true),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: widget.isSqftSelected
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(Dimens.fifty),
                ),
                alignment: Alignment.center,
                child: AppText(
                  text: 'sqft',
                  fontSize: Dimens.twelve,
                  fontWeight: FontWeight.w600,
                  color: widget.isSqftSelected
                      ? AppColors.color1A1C1E
                      : Colors.white,
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => _toggle(false),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: !widget.isSqftSelected
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(Dimens.fifty),
                ),
                alignment: Alignment.center,
                child: AppText(
                  text: 'sqm', // Fixed label here
                  fontSize: Dimens.twelve,
                  fontWeight: FontWeight.w600,
                  color: !widget.isSqftSelected
                      ? AppColors.color1A1C1E
                      : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
