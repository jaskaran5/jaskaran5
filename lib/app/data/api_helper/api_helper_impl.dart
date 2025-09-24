import 'dart:async';

import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:get/get.dart';

import 'api_end_points.dart';
import 'api_helper.dart';

class ApiHelperImpl extends GetConnect implements ApiHelper {
  @override
  void onInit() {
    httpClient.baseUrl = ApiEndPoints.apiUrl;
    httpClient.timeout = Constants.timeout;

    addRequestModifier();

    httpClient.addResponseModifier((request, response) {
      printInfo(
        info:
            'STATUS CODE: ${response.statusCode}\n'
            'RESPONSE OF ${request.url.path.replaceAll(ApiEndPoints.apiUrl, "")} 👉👉👉: \n${response.bodyString?.toString() ?? ''}',
      );
      return response;
    });
  }

  void addRequestModifier() {
    httpClient.addRequestModifier<dynamic>((request) async {
      final haveAuth = await LocalStorage.instance.hasData(
        keyName: Constants.authToken,
      );
      final authToken = LocalStorage.instance.getValue<String?>(
        keyName: Constants.authToken,
      );
      if (haveAuth) {
        request.headers['Authorization'] = authToken ?? '';
      }
      request.headers['Accept'] = 'application/json';

      printInfo(info: 'HEADERS: ${request.headers}\n');

      return request;
    });
  }

  @override
  Future<Response<dynamic>> getApi(url) async {
    printInfo(
      info:
          'REQUEST ║ GET API \n'
          'url 👉👉: ${ApiEndPoints.apiUrl}$url\n',
    );
    return (await checkNetwork()) ?? get(url);
  }

  @override
  Future<Response> postApi(url, body) async {
    printInfo(
      info:
          'REQUEST ║ POST API \n'
          'URL 👉👉: ${ApiEndPoints.apiUrl}$url\n'
          'BODY 👉👉: $body\n',
    );
    return (await checkNetwork()) ?? post(url, body);
  }

  /// for check network.
  Future<Response?> checkNetwork() async {
    if (!await Utils.hasNetwork()) {
      return Response(
        body: {
          'success': false,
          'message': TranslationKeys.pleaseCheckYourInternetConnection.tr,
        },
      );
    }
    return null;
  }
}
