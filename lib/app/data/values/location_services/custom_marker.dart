import 'package:Gate01/app/common/widgets/custom_cache_network_image.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets.dart' show Assets;

class CustomMarker extends StatelessWidget {
  const CustomMarker({super.key, required this.image, this.isSelected = false});
  final String image;

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(
            isSelected ? Assets.mapSvg : Assets.defaultMap,
            width: 150,
            height: 150,
          ),
          if (isSelected)
            Positioned(
              top: Dimens.eight,
              child: CustomCacheNetworkImage(
                img: image,
                imageRadius: Dimens.fifty,
                size: Dimens.ninety,
              ),
            ),
        ],
      ),
    );
  }
}
