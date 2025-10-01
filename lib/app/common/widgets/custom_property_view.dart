import 'package:Gate01/app/data/models/property_prefrence_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:Gate01/app/common/widgets/custom_property_select_tile.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';

import 'app_text.dart';

class CustomPropertyView extends StatelessWidget {
  const CustomPropertyView({
    super.key,
    this.heading = '',
    required this.list,
    required this.onTap,
    this.onRemove,
  });
  final String heading;
  final List<PropertyPreferenceModel> list;
  final Function(String selectedData) onTap;
  final Function(String? data)? onRemove;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Dimens.edgeInsets20.copyWith(bottom: Dimens.twentyFour),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Dimens.eighteen,
        children: [
          if (heading.isNotEmpty)
            AppText(text: heading, fontWeight: FontWeight.w600, maxLines: 1),
          Wrap(
            spacing: Dimens.twelve,
            runSpacing: Dimens.twelve,
            crossAxisAlignment: WrapCrossAlignment.start,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: list
                .map(
                  (e) => GestureDetector(
                    onTap: () {
                      onTap(e.title);
                    },
                    child: CustomPropertySelectTile(
                      title: e.title,
                      image: e.image,
                      showImage: e.image != null,
                      isSelected: e.isSelected,
                      onRemove: onRemove,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
