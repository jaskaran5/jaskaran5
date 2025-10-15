import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

class CustomPropertyTile extends StatelessWidget {
  const CustomPropertyTile({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subTitle,
    required this.price,

    this.onTapLike,
    this.isLiked = false,
    this.onTapShare,
  });
  final String imageUrl, title, subTitle, price;
  final bool isLiked;
  final Function()? onTapLike, onTapShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Dimens.edgeInsets6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.eighteen),
        border: Border.all(color: AppColors.color313136, width: Dimens.one),
        color: AppColors.color1C1C20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Dimens.fourteen,
        children: [
          Stack(
            children: [
              CustomCacheNetworkImage(
                img: imageUrl,
                size: Dimens.twoHundred,
                width: Get.width,
                imageRadius: Dimens.sixteen,
              ),
              Positioned(
                top: Dimens.ten,
                right: Dimens.ten,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Dimens.ten,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: onTapLike,
                      child: SvgPicture.asset(
                        isLiked ? Assets.postLiked : Assets.postUnLiked,
                        height: Dimens.thirtyTwo,
                        width: Dimens.thirtyTwo,
                      ),
                    ),
                    InkWell(
                      onTap: onTapShare,
                      child: SvgPicture.asset(
                        Assets.postShare,
                        height: Dimens.thirtyTwo,
                        width: Dimens.thirtyTwo,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: Dimens.edgeInsetsSH8,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Dimens.twelve,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: Dimens.four,
                    children: [
                      AppText(
                        text: title,
                        fontSize: Dimens.sixteen,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                      ),
                      AppText(
                        text: subTitle,
                        fontSize: Dimens.twelve,
                        fontWeight: FontWeight.w500,
                        color: AppColors.colorWhite.withValues(alpha: .6),
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: Dimens.edgeInsets6,
                  decoration: BoxDecoration(
                    color: AppColors.colorD6FF41.withValues(alpha: .28),
                    borderRadius: BorderRadius.circular(Dimens.six),
                  ),
                  child: AppText(
                    text: price,
                    fontWeight: FontWeight.w600,
                    fontSize: Dimens.sixteen,
                    color: AppColors.colorD6FF41,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
          Dimens.box0,
        ],
      ),
    );
  }
}
