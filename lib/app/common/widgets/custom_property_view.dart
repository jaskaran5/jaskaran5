import 'package:flutter/cupertino.dart';
import 'package:gate_01/app/common/widgets/custom_property_select_tile.dart';
import 'package:gate_01/app/data/values/styles/dimens.dart';

import 'app_text.dart';

class CustomPropertyView extends StatelessWidget {
  const CustomPropertyView({
    super.key,
    this.heading = '',
    required this.list,
  });
  final String heading;
  final List<Map<String, dynamic>> list;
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
                  (e) => CustomPropertySelectTile(
                    title: e['title'],
                    image: e['image'],
                    isSelected: e['isSelected'] ?? false,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
