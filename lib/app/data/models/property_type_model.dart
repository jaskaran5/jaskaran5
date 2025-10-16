// To parse this JSON data, do
//
//     final propertyTypeModel = propertyTypeModelFromJson(jsonString);

import 'dart:convert';

PropertyTypeModel propertyTypeModelFromJson(String str) =>
    PropertyTypeModel.fromJson(json.decode(str));

String propertyTypeModelToJson(PropertyTypeModel data) =>
    json.encode(data.toJson());

class PropertyTypeModel {
  final String type;
  bool isSelected;

  PropertyTypeModel({required this.type, this.isSelected = false});

  factory PropertyTypeModel.fromJson(Map<String, dynamic> json) =>
      PropertyTypeModel(type: json["type"], isSelected: json["isSelected"] ?? false);

  Map<String, dynamic> toJson() => {"type": type, "isSelected": isSelected};
}
