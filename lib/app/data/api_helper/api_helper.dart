import 'package:get/get.dart';


abstract class ApiHelper {
  static ApiHelper get to => Get.find();

  Future<Response> getApi(dynamic url);
  Future<Response> postApi(dynamic url, body);
}
