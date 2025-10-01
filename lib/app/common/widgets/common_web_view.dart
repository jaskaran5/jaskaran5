import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
// // Import for Android features.
// import 'package:webview_flutter_android/webview_flutter_android.dart';
// // Import for iOS/macOS features.
// import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import '../../data/values/internationalization/translation_keys.dart';

class CommonWebView extends StatefulWidget {
  const CommonWebView({super.key, required this.appBarTitle, this.url});
  final String appBarTitle;
  final String? url;
  @override
  State<CommonWebView> createState() => _CommonWebViewState();
}

class _CommonWebViewState extends State<CommonWebView> {
  late final WebViewController controller;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    // Initialize the controller properly
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Get.theme.scaffoldBackgroundColor)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            debugPrint("on page started called");
          },
          onProgress: (int progress) {
            debugPrint("progress is:-->> $progress");
            if (progress == 100) {
              isLoading = false;
              setState(() {}); // move setState here
            }
          },
          onPageFinished: (String url) {
            debugPrint("Page finished: $url");
          },
          onUrlChange: (UrlChange change) {
            debugPrint('Url change: ${change.url}');
          },
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
          onHttpError: (HttpResponseError error) {
            debugPrint("HTTP error: ${error.response?.statusCode}");
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Web resource error: ${error.description}');
          },
        ),
      );

    // Decide which URL to load
    final Uri url = Uri.parse(
      widget.url != null
          ? widget.url!
          : widget.appBarTitle == TranslationKeys.privacyPolicies.tr
          ? ApiEndPoints.privacyUrl
          : widget.appBarTitle == TranslationKeys.termsAndCondition.tr
          ? ApiEndPoints.termsAndConditionUrl
          : 'https://www.google.com',
    );

    controller.loadRequest(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: widget.appBarTitle),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            WebViewWidget(controller: controller),
            if (isLoading)
              Center(
                child: CircularProgressIndicator(color: AppColors.colorD6FF41),
              ),
          ],
        ),
      ),
    );
  }
}
