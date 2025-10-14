import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/api_helper/api_helper.dart';
import 'package:Gate01/app/data/api_helper/api_response_extenshion.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PropertyDetailController extends GetxController {
  ApiHelper apiHelper = ApiHelper.to;

  @override
  void onInit() {
    super.onInit();
    var id = Get.arguments;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (id != null) {
        getPropertyDetail(id: id);
      }
    });
  }

  void getPropertyDetail({required int id}) async {
    try {
      await apiHelper
          .getApi("${ApiEndPoints.getPropertyDetail}=$id")
          .apiResponse(
            (response) {
              if (response.success == true) {
                print('Response ${response.data}');
              }
            },
            onError: (error) {
              Utils.toastMessage(message: error ?? '');
            },
          );
    } catch (e, s) {
      debugPrint(
        'getPropertyDetail api error ${e.toString()} and line number ${s.toString()}',
      );
      Utils.toastMessage(message: e.toString());
    }
  }
}
