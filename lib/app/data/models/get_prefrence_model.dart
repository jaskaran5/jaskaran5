// To parse this JSON data, do
//
//     final getPreferenceModel = getPreferenceModelFromJson(jsonString);

import 'dart:convert';

GetPreferenceModel getPreferenceModelFromJson(String str) =>
    GetPreferenceModel.fromJson(json.decode(str));

String getPreferenceModelToJson(GetPreferenceModel data) =>
    json.encode(data.toJson());

class GetPreferenceModel {
  final int? id;
  final int? userId;
  final String? purpose;
  final List<dynamic>? cities;
  final int? budgetRangeMin;
  final int? budgetRangeMax;
  final List<String>? propertyTypes;
  final String? sizeRangeMin;
  final String? sizeRangeMax;
  final String? rangeType;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  GetPreferenceModel({
    this.id,
    this.userId,
    this.purpose,
    this.cities,
    this.budgetRangeMin,
    this.budgetRangeMax,
    this.propertyTypes,
    this.sizeRangeMin,
    this.sizeRangeMax,
    this.rangeType,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory GetPreferenceModel.fromJson(Map<String, dynamic> json) =>
      GetPreferenceModel(
        id: json["id"],
        userId: json["userID"],
        purpose: json["purpose"],
        cities: json["cities"] == null
            ? []
            : List<dynamic>.from(json["cities"]!.map((x) => x)),
        budgetRangeMin: json["budgetRangeMin"],
        budgetRangeMax: json["budgetRangeMax"],
        propertyTypes: json["propertyTypes"] == null
            ? []
            : List<String>.from(json["propertyTypes"]!.map((x) => x)),
        sizeRangeMin: json["sizeRangeMin"],
        sizeRangeMax: json["sizeRangeMax"],
        rangeType: json["rangeType"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "userID": userId,
    "purpose": purpose,
    "cities": cities == null ? [] : List<dynamic>.from(cities!.map((x) => x)),
    "budgetRangeMin": budgetRangeMin,
    "budgetRangeMax": budgetRangeMax,
    "propertyTypes": propertyTypes == null
        ? []
        : List<dynamic>.from(propertyTypes!.map((x) => x)),
    "sizeRangeMin": sizeRangeMin,
    "sizeRangeMax": sizeRangeMax,
    "rangeType": rangeType,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
