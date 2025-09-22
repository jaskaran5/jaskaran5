import 'package:Gate01/app/data/values/constants.dart';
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
        CommonResponse response = CommonResponse.fromJson(
          value.body as Map<String, dynamic>,
        );

        if (result['success']) {
          onResponse(response);
        } else {
          if (onError != null) {
            onError(result['message']);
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
