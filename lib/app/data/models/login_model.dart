// To parse this JSON data, do
//
//     final logInModel = logInModelFromJson(jsonString);

import 'dart:convert';

LogInModel logInModelFromJson(String str) =>
    LogInModel.fromJson(json.decode(str));

String logInModelToJson(LogInModel data) => json.encode(data.toJson());

class LogInModel {
  final int? id;
  final dynamic firstName;
  final dynamic lastName;
  final String? email;
  final dynamic otp;
  final dynamic phoneNumber;
  final dynamic userProfile;
  final String? gender;
  final dynamic address;
  final dynamic latitude;
  final dynamic longitude;
  final dynamic about;
  final dynamic language;
  final String? deviceToken;
  final dynamic deviceId;
  final String? deviceType;
  final dynamic socialId;
  final String? loginType;
  final int? isSubscription;
  final int? isDelete;
  final int? isNotification;
  final int? isProfile;
  final dynamic emailVerifiedAt;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? token;

  LogInModel({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.otp,
    this.phoneNumber,
    this.userProfile,
    this.gender,
    this.address,
    this.latitude,
    this.longitude,
    this.about,
    this.language,
    this.deviceToken,
    this.deviceId,
    this.deviceType,
    this.socialId,
    this.loginType,
    this.isSubscription,
    this.isDelete,
    this.isNotification,
    this.isProfile,
    this.emailVerifiedAt,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.token,
  });

  factory LogInModel.fromJson(Map<String, dynamic> json) => LogInModel(
    id: json["id"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    email: json["email"],
    otp: json["otp"],
    phoneNumber: json["phoneNumber"],
    userProfile: json["userProfile"],
    gender: json["gender"],
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    about: json["about"],
    language: json["language"],
    deviceToken: json["deviceToken"],
    deviceId: json["deviceID"],
    deviceType: json["deviceType"],
    socialId: json["socialID"],
    loginType: json["loginType"],
    isSubscription: json["isSubscription"],
    isDelete: json["isDelete"],
    isNotification: json["isNotification"],
    isProfile: json["isProfile"],
    emailVerifiedAt: json["email_verified_at"],
    status: json["status"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "otp": otp,
    "phoneNumber": phoneNumber,
    "userProfile": userProfile,
    "gender": gender,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "about": about,
    "language": language,
    "deviceToken": deviceToken,
    "deviceID": deviceId,
    "deviceType": deviceType,
    "socialID": socialId,
    "loginType": loginType,
    "isSubscription": isSubscription,
    "isDelete": isDelete,
    "isNotification": isNotification,
    "isProfile": isProfile,
    "email_verified_at": emailVerifiedAt,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "token": token,
  };
}
