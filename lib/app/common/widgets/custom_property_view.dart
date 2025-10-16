import 'package:flutter/cupertino.dart';
import 'package:Gate01/app/data/models/property_prefrence_model.dart';
import 'package:Gate01/app/data/models/property_type_model.dart';
import 'package:Gate01/app/common/widgets/custom_property_select_tile.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'app_text.dart';

class CustomPropertyView<T> extends StatelessWidget {
  const CustomPropertyView({
    super.key,
    this.heading = '',
    required this.list,
    required this.onTap,
    this.propertyTypes,
    this.onRemove,
  });

  final String heading;
  final List<PropertyPreferenceModel> list;
  final List<PropertyTypeModel>? propertyTypes;
  final void Function(T selectedData) onTap;
  final void Function(String? data)? onRemove;

  @override
  Widget build(BuildContext context) {
    final isTypeMode = propertyTypes != null;

    final items = isTypeMode
        ? propertyTypes!
        .map<Widget>(
          (e) => GestureDetector(
        onTap: () => onTap(e as T),
        child: CustomPropertySelectTile(
          title: e.type,
          image: '',
          showImage: false,
          isSelected: e.isSelected,
          onRemove: onRemove,
        ),
      ),
    )
        .toList()
        : list
        .map<Widget>(
          (e) => GestureDetector(
        onTap: () => onTap(e as T),
        child: CustomPropertySelectTile(
          title: e.title,
          image: e.image,
          showImage: e.image != null,
          isSelected: e.isSelected,
          onRemove: onRemove,
        ),
      ),
    )
        .toList();

    return Padding(
      padding: Dimens.edgeInsets20.copyWith(bottom: Dimens.twentyFour),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Dimens.eighteen,
        children: [
          if (heading.isNotEmpty)
            AppText(
              text: heading,
              fontWeight: FontWeight.w600,
              maxLines: 1,
            ),
          Wrap(
            spacing: Dimens.twelve,
            runSpacing: Dimens.twelve,
            children: items,
          ),
        ],
      ),
    );
  }
}
