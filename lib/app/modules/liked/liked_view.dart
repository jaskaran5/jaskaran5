import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:get/get.dart';

import '../../common/widgets/custom_property_tile.dart';
import '../../data/values/styles/dimens.dart';

class LikedView extends StatelessWidget {
  const LikedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(
        title: TranslationKeys.likedProperties.tr,
        showBackButton: false,
        toolbarHeight: Dimens.sixty,
      ),
      body: PopScope(
        canPop: false,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.color121214,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(Dimens.thirtyTwo),
              topLeft: Radius.circular(Dimens.thirtyTwo),
            ),
          ),
          child: Padding(
            padding: Dimens.edgeInsets20,
            child: ListView.builder(
              padding: Dimens.edgeInsets0.copyWith(
                top: Dimens.twentyFour,
                bottom: Dimens.fifty,
              ),
              itemCount: 10,
              physics: AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) => Padding(
                padding: Dimens.edgeInsets0.copyWith(bottom: Dimens.eighteen),
                child: CustomPropertyTile(
                  imageUrl:
                      'https://i.ytimg.com/vi/_L6jEtMK8No/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLD3Jf8E6GHx6CjfSmFk80hileTi_A',
                  title: 'The east apartment',
                  subTitle: '4517 Washington Ave. Manchester',
                  price: '\$150',
                  priceType: 'sqft',
                  isLiked: true,
                  onTapLike: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
