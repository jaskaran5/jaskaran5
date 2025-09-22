import 'dart:io';

import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  RxBool showPass = false.obs;
  RxBool showConfirmPass = false.obs;

  /// signup api
  Future<void> signUp() async {
    try {
      var body = {
        "email": 'js@yopmail.com',
        "password": 'Pass@123',
        "deviceType": Platform.isAndroid ? 'android' : 'ios',
        "deviceToken": 'empty',
      };
      apiHelper
          .postApi(ApiEndPoints.register, body)
          .apiResponse(
            (response) {
              print('Respone:$response');
            },
            onError: (error) {
              print('Signup Error:$error');
            },
          );
    } catch (e) {
      print('e:$e');
    }
  }
}
