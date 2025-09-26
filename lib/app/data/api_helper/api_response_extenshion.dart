import 'package:Gate01/app/data/values/constants.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../values/utils.dart';
import 'common_response_model.dart';

extension FutureExt<T> on Future<Response<T?>> {
  Future<void> apiResponse(
    Function(CommonResponse response) onResponse, {
    Function(String? error)? onError,
    bool showLoading = true,
  }) async {
    /// Show loading dialog if specified
    if (showLoading) Utils.loadingDialog();
    try {
      final value = await timeout(
        Constants.timeout,
        onTimeout: () {
          Utils.closeDialog();
          throw Response(statusText: 'Time Out error');
        },
      );

      /// Close loading dialog once the response is received
      Utils.closeDialog();

      /// Check if the response body is not null
      if (value.body != null) {
        final result = value.body as Map<String, dynamic>;
        CommonResponse response = CommonResponse.fromJson(result);

        if (response.success == true) {
          onResponse(response);
        } else {
          if (onError != null) {
            /// this is for when token is expired or not token.
            if (value.statusText?.toLowerCase() == 'unauthorized' &&
                value.statusCode == 401) {
              Get.offAllNamed(Routes.loginView);
            }
            onError(response.message);
          }
        }
      }
    } catch (e) {
      /// Close loading dialog on error
      Utils.closeDialog();

      final String errorMessage = e.toString();

      /// Pass the error message to the onError callback
      if (onError != null) {
        onError(errorMessage);
      }

      /// Log the error for debugging purposes
      printError(info: 'catchError: error: $e\nerrorMessage: $errorMessage');
    }
  }
}
