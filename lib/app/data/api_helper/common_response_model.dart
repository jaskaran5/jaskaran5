import 'dart:convert';

CommonResponse commonResponseFromJson(String str) =>
    CommonResponse.fromJson(json.decode(str));

String commonResponseToJson(CommonResponse data) => json.encode(data.toJson());

class CommonResponse {
  bool? success;
  int? statusCode;
  String? message;
  dynamic data;

  CommonResponse({
    this.statusCode,
    this.message,
    this.data,
    this.success,
  });

  factory CommonResponse.fromJson(Map<String, dynamic> json) => CommonResponse(
        statusCode: json["statusCode"],
        message: json["message"],
        data: json["data"],
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "message": message,
        "data": data,
        "success": success,
      };
}
