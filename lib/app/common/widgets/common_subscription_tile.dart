import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/common/widgets/app_text.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';

class CommonSubscriptionTile extends StatelessWidget {
  const CommonSubscriptionTile({
    super.key,
    required this.isSelected,
    required this.price,
    required this.priceType,
    required this.duration,
    required this.subTitle,
    this.isPopular,
    this.discount,
  });
  final bool isSelected;
  final String price;
  final String priceType;
  final String duration;
  final String subTitle;
  final bool? isPopular;
  final String? discount;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.edgeInsets20,
      decoration: BoxDecoration(
        color: AppColors.colorWhite.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(Dimens.twelve),
        border: isSelected
            ? Border.all(color: AppColors.colorD6FF41, width: Dimens.one)
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Dimens.twentyFour,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Dimens.six,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        AppText(
                          text: price + priceType,
                          fontSize: Dimens.twentyFour,
                          fontWeight: FontWeight.w700,
                        ),
                        Padding(
                          padding: Dimens.edgeInsets0.copyWith(
                            top: Dimens.five,
                            left: Dimens.two,
                          ),
                          child: AppText(
                            text: duration,
                            fontSize: Dimens.twelve,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (isPopular != null) ...[
                          Dimens.boxW6,
                          Container(
                            padding: isPopular != true
                                ? Dimens.edgeInsets8
                                : Dimens.edgeInsetsSH18V6,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.colorD6FF41,
                                width: Dimens.one,
                              ),
                              borderRadius: BorderRadius.circular(Dimens.fifty),
                            ),
                            child: AppText(
                              text: isPopular == true
                                  ? 'Popular'
                                  : 'Most Savings',
                              fontSize: Dimens.twelve,
                              fontWeight: FontWeight.w700,
                              color: AppColors.colorD6FF41,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (discount != null)
                      AppText(
                        text: discount ?? '',
                        fontWeight: FontWeight.w600,
                        fontSize: Dimens.twelve,
                        color: AppColors.colorWhite.withValues(alpha: .48),
                      ),
                  ],
                ),
              ),
              SvgPicture.asset(
                isSelected ? Assets.selected : Assets.unselected,
                height: Dimens.twentyEight,
                width: Dimens.twentyEight,
              ),
            ],
          ),
          AppText(
            text: subTitle,
            fontSize: Dimens.twelve,
            textAlign: TextAlign.start,
            height: 1.4,
            color: AppColors.colorWhite.withValues(alpha: .74),
          ),
        ],
      ),
    );
  }
}
