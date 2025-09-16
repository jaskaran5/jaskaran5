import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../data/values/assets.dart';
import '../../data/values/styles/app_colors.dart';
import '../../data/values/styles/dimens.dart';

class CustomCacheNetworkImage extends StatelessWidget {
  final String img;
  final double size;
  final double? width;
  final double imageRadius;
  final BorderRadiusGeometry? imageBorderRadius;
  final BoxFit? fit;
  final BoxBorder? imageBorder;

  const CustomCacheNetworkImage({
    super.key,
    required this.img,
    required this.size,
    this.width,
    required this.imageRadius,
    this.imageBorderRadius,
    this.fit,
    this.imageBorder,
  });

  @override
  Widget build(BuildContext context) {
    return (img.isEmpty)
        ? Container(
            height: size,
            width: size,
            padding: Dimens.edgeInsets0,
            decoration: BoxDecoration(
              borderRadius:
                  imageBorderRadius ?? BorderRadius.circular(Dimens.hundred),
            ),
            child: SvgPicture.asset(
              Assets.user,
              height: size,
              width: size,
              fit: BoxFit.cover,
            ),
          )
        : CachedNetworkImage(
            imageUrl: img,
            height: size,
            width: width ?? size,
            fit: BoxFit.cover,
            imageBuilder: (context, imageProvider) => Container(
              height: size,
              width: width ?? size,
              decoration: BoxDecoration(
                border: imageBorder,
                borderRadius:
                    imageBorderRadius ?? BorderRadius.circular(imageRadius),
                image: DecorationImage(
                  image: imageProvider,
                  fit: fit ?? BoxFit.cover,
                ),
              ),
            ),
            progressIndicatorBuilder: (context, url, downloadProgress) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(imageRadius),
                child: Shimmer.fromColors(
                  baseColor: AppColors.color313136,
                  highlightColor: AppColors.color121214,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: imageBorderRadius,
                    ),
                  ),
                ),
              );
            },
            errorWidget: (context, url, error) => Container(
              height: size,
              width: width ?? size,
              decoration: BoxDecoration(
                color: AppColors.colorWhite,
                borderRadius:
                    imageBorderRadius ?? BorderRadius.circular(imageRadius),
                border: Border.all(
                  color: Colors.transparent,
                  width: Dimens.one,
                ),
              ),
              child: SvgPicture.asset(
                Assets.user,
                height: Dimens.seventy,
                width: Dimens.seventy,
              ),
            ),
          );
  }
}
