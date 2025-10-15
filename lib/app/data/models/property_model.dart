// To parse this JSON data, do
//
//     final propertyModel = propertyModelFromJson(jsonString);

import 'dart:convert';

PropertyModel propertyModelFromJson(String str) =>
    PropertyModel.fromJson(json.decode(str));

String propertyModelToJson(PropertyModel data) => json.encode(data.toJson());

class PropertyModel {
  final int? id;
  final int? propertyID;
  int? isLiked;
  final String? title;
  final String? listingID;
  final String? propertyListingID;
  final String? location;
  final String? price;
  final String? image;
  final String? livingSpace;
  final List<dynamic>? images;

  PropertyModel({
    this.id,
    this.title,
    this.listingID,
    this.propertyListingID,
    this.location,
    this.price,
    this.image,
    this.livingSpace,
    this.images,
    this.isLiked,
    this.propertyID,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) => PropertyModel(
    id: json["id"],
    title: json["title"],
    listingID: json["listingID"],
    propertyListingID: json["propertyListingID"],
    location: json["location"],
    price: json["price"],
    image: json["image"],
    livingSpace: json["livingSpace"],
    isLiked: json["isLiked"],
    propertyID: json["propertyID"],
    images: json["images"] == null
        ? []
        : List<dynamic>.from(json["images"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "propertyID": propertyID,
    "title": title,
    "location": location,
    "listingID": listingID,
    "propertyListingID": propertyListingID,
    "price": price,
    "image": image,
    "livingSpace": livingSpace,
    "isLiked": isLiked,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
  };
}
