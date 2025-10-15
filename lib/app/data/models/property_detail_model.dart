// To parse this JSON data, do
//
//     final propertyDetailModel = propertyDetailModelFromJson(jsonString);

import 'dart:convert';

PropertyDetailModel propertyDetailModelFromJson(String str) =>
    PropertyDetailModel.fromJson(json.decode(str));

String propertyDetailModelToJson(PropertyDetailModel data) =>
    json.encode(data.toJson());

class PropertyDetailModel {
  final int? id;
  final String? title;
  final String? price;
  final String? rooms;
  final String? livingSpace;
  final String? location;
  final dynamic city;
  final dynamic state;
  final dynamic country;
  final dynamic zipcode;
  final String? latitude;
  final String? longitude;
  final String? surroundings;
  final String? availableFrom;
  final String? type;
  final String? bathrooms;
  final String? surface;
  final String? refurbishment;
  final String? yearBuilt;
  final String? features;
  final String? description;
  final String? name;
  final String? userAddress;
  final String? phoneNumber;
  final String? listingId;
  final String? objectRef;
  final dynamic mainInfo;
  final String? propertyType;
  final String? url;
  final String? website;
  final String? image;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<dynamic>? images;
  int? isLiked;
  final List<Detail>? detail;

  PropertyDetailModel({
    this.id,
    this.title,
    this.price,
    this.rooms,
    this.livingSpace,
    this.location,
    this.city,
    this.state,
    this.country,
    this.zipcode,
    this.latitude,
    this.longitude,
    this.surroundings,
    this.availableFrom,
    this.type,
    this.bathrooms,
    this.surface,
    this.refurbishment,
    this.yearBuilt,
    this.features,
    this.description,
    this.name,
    this.userAddress,
    this.phoneNumber,
    this.listingId,
    this.objectRef,
    this.mainInfo,
    this.propertyType,
    this.url,
    this.website,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.images,
    this.isLiked,
    this.detail,
  });

  factory PropertyDetailModel.fromJson(Map<String, dynamic> json) =>
      PropertyDetailModel(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        rooms: json["rooms"],
        livingSpace: json["livingSpace"],
        location: json["location"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        zipcode: json["zipcode"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        surroundings: json["surroundings"],
        availableFrom: json["availableFrom"],
        type: json["type"],
        bathrooms: json["bathrooms"],
        surface: json["surface"],
        refurbishment: json["refurbishment"],
        yearBuilt: json["yearBuilt"],
        features: json["features"],
        description: json["description"],
        name: json["name"],
        userAddress: json["userAddress"],
        phoneNumber: json["phoneNumber"],
        listingId: json["listingID"],
        objectRef: json["objectRef"],
        mainInfo: json["mainInfo"],
        propertyType: json["propertyType"],
        url: json["url"],
        website: json["website"],
        image: json["image"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        images: json["images"] == null
            ? []
            : List<dynamic>.from(json["images"]!.map((x) => x)),
        isLiked: json["isLiked"],
        detail: json["detail"] == null
            ? []
            : List<Detail>.from(json["detail"]!.map((x) => Detail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "price": price,
    "rooms": rooms,
    "livingSpace": livingSpace,
    "location": location,
    "city": city,
    "state": state,
    "country": country,
    "zipcode": zipcode,
    "latitude": latitude,
    "longitude": longitude,
    "surroundings": surroundings,
    "availableFrom": availableFrom,
    "type": type,
    "bathrooms": bathrooms,
    "surface": surface,
    "refurbishment": refurbishment,
    "yearBuilt": yearBuilt,
    "features": features,
    "description": description,
    "name": name,
    "userAddress": userAddress,
    "phoneNumber": phoneNumber,
    "listingID": listingId,
    "objectRef": objectRef,
    "mainInfo": mainInfo,
    "propertyType": propertyType,
    "url": url,
    "website": website,
    "image": image,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
    "isLiked": isLiked,
    "detail": detail == null
        ? []
        : List<dynamic>.from(detail!.map((x) => x.toJson())),
  };
}

class Detail {
  final String? name;
  final String? value;

  Detail({this.name, this.value});

  factory Detail.fromJson(Map<String, dynamic> json) =>
      Detail(name: json["name"], value: json["value"]);

  Map<String, dynamic> toJson() => {"name": name, "value": value};
}
