import 'dart:io';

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
  final double? height;
  final double? imageRadius;
  final BorderRadiusGeometry? imageBorderRadius;
  final BoxFit? fit;
  final BoxBorder? imageBorder;
  final bool? isSvg;
  final bool? isFile;

  const CustomCacheNetworkImage({
    super.key,
    required this.img,
    this.size = 0.0,
    this.width,
    this.height,
    this.imageRadius,
    this.imageBorderRadius,
    this.fit,
    this.imageBorder,
    this.isSvg,
    this.isFile,
  });

  @override
  Widget build(BuildContext context) {
    return (img.isEmpty)
        ? Container(
            height: height ?? size,
            width: width ?? size,
            padding: Dimens.edgeInsets0,
            decoration: BoxDecoration(
              borderRadius:
                  imageBorderRadius ?? BorderRadius.circular(Dimens.hundred),
            ),
            child: SvgPicture.asset(
              Assets.user,
              height: height ?? size / 2,
              width: width ?? size / 2,
              fit: BoxFit.cover,
            ),
          )
        : img.contains('https') || img.contains('http')
        ? CachedNetworkImage(
            imageUrl: img,
            height: height ?? size,
            width: width ?? size,
            fit: BoxFit.cover,
            imageBuilder: (context, imageProvider) => Container(
              height: height ?? size,
              width: width ?? size,
              decoration: BoxDecoration(
                border: imageBorder,
                borderRadius:
                    imageBorderRadius ??
                    BorderRadius.circular(imageRadius ?? 0),
                image: DecorationImage(
                  image: imageProvider,
                  fit: fit ?? BoxFit.cover,
                ),
              ),
            ),
            progressIndicatorBuilder: (context, url, downloadProgress) {
              return ClipRRect(
                borderRadius:
                    imageBorderRadius ??
                    BorderRadius.circular(imageRadius ?? 0),
                child: Shimmer.fromColors(
                  baseColor: AppColors.color313136,
                  highlightColor: AppColors.color121214,
                  child: Container(
                    width: height ?? size,
                    height: width ?? size,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: imageBorderRadius,
                    ),
                  ),
                ),
              );
            },
            errorWidget: (context, url, error) => Container(
              height: height ?? size,
              width: width ?? size,
              decoration: BoxDecoration(
                color: AppColors.colorWhite,
                borderRadius:
                    imageBorderRadius ??
                    BorderRadius.circular(imageRadius ?? 0),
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
          )
        : isSvg != null
        ? ClipRRect(
            borderRadius:
                imageBorderRadius ?? BorderRadius.circular(imageRadius ?? 0),
            child: SvgPicture.asset(img, width: size, height: size),
          )
        : isFile != null
        ? ClipRRect(
            borderRadius:
                imageBorderRadius ?? BorderRadius.circular(imageRadius ?? 0),
            child: Image.file(
              File(img),
              height: height ?? size,
              width: width ?? size,
              fit: BoxFit.cover,
            ),
          )
        : Dimens.box0;
  }
}
