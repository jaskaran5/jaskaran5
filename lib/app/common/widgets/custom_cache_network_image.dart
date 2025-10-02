import 'dart:io';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../data/values/styles/app_colors.dart';

class CustomCacheNetworkImage extends StatelessWidget {
  final String img;
  final double size;
  final double? width;
  final double? height;
  final double? imageRadius;
  final BorderRadius? imageBorderRadius;
  final BoxFit? fit;
  final BoxBorder? imageBorder;
  final bool? isSvg;
  final bool? isFile;
  final String? userName;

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
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    final double finalHeight = height ?? size;
    final double finalWidth = width ?? size;
    final BorderRadius borderRadius =
        imageBorderRadius ?? BorderRadius.circular(imageRadius ?? 0);

    if (isSvg == true) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: SvgPicture.asset(
          img,
          width: finalWidth,
          height: finalHeight,
          fit: fit ?? BoxFit.contain,
        ),
      );
    }

    if (isFile == true && !img.contains('http')) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: Image.file(
          File(img),
          height: finalHeight,
          width: finalWidth,
          fit: fit ?? BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              _buildErrorWidget(finalWidth, finalHeight, borderRadius),
        ),
      );
    }

    if (img.startsWith('http')) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: CachedNetworkImage(
          imageUrl: img,
          height: finalHeight,
          width: finalWidth,
          fit: fit ?? BoxFit.cover,
          placeholderFadeInDuration: const Duration(milliseconds: 300),
          fadeInDuration: const Duration(milliseconds: 300),
          placeholder: (context, url) =>
              _buildShimmerPlaceholder(finalWidth, finalHeight, borderRadius),
          imageBuilder: (context, imageProvider) {
            return Container(
              height: finalHeight,
              width: finalWidth,
              decoration: BoxDecoration(
                border: imageBorder,
                borderRadius: borderRadius,
                image: DecorationImage(
                  image: imageProvider,
                  fit: fit ?? BoxFit.cover,
                ),
              ),
            );
          },
          errorWidget: (context, url, error) =>
              _buildErrorWidget(finalWidth, finalHeight, borderRadius),
        ),
      );
    }

    return _buildErrorWidget(finalWidth, finalHeight, borderRadius);
  }

  /// Shimmer placeholder
  Widget _buildShimmerPlaceholder(
    double width,
    double height,
    BorderRadius radius,
  ) {
    return ClipRRect(
      borderRadius: radius,
      child: Shimmer.fromColors(
        baseColor: AppColors.color313136,
        highlightColor: AppColors.color121214,
        child: Container(
          width: width,
          height: height,
          color: Colors.grey.shade300,
        ),
      ),
    );
  }

  /// Error Widget: Show initial or fallback icon
  Widget _buildErrorWidget(
    double width,
    double height,
    BorderRadius borderRadius,
  ) {
    if (userName != null && userName?.isNotEmpty == true) {
      return Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppColors.colorD6FF41,
          borderRadius: borderRadius,
        ),
        alignment: Alignment.center,
        child: AppText(
          text: userName![0].toUpperCase(),
          fontWeight: FontWeight.w700,
          color: AppColors.color121214,
          textAlign: TextAlign.center,
          maxLines: 1,
          fontSize: Dimens.twentyFour,
        ),
      );
    }

    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: borderRadius,
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        size: width / 2,
        color: Colors.grey,
      ),
    );
  }
}
