import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/common/widgets/app_text.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';

class CustomNotificationTile extends StatelessWidget {
  const CustomNotificationTile({
    super.key,
    required this.title,
    required this.subTitle,
    required this.time,
  });
  final String title, subTitle, time;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.edgeInsetsSH16V20,
      decoration: BoxDecoration(
        color: AppColors.color1C1C20,
        borderRadius: BorderRadius.circular(Dimens.eighteen),
        border: Border.all(color: AppColors.color313136, width: Dimens.one),
      ),
      child: Row(
        spacing: Dimens.fourteen,
        children: [
          SvgPicture.asset(
            Assets.bell,
            height: Dimens.twentyFour,
            width: Dimens.twentyFour,
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Dimens.fourteen,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: AppText(
                        text: title,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    AppText(
                      text: time,
                      fontSize: Dimens.twelve,
                      maxLines: 1,

                      color: AppColors.color8C8C8C,
                    ),
                  ],
                ),
                AppText(
                  text: subTitle,
                  fontSize: Dimens.twelve,
                  textAlign: TextAlign.start,

                  color: AppColors.color757575,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
