import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/data/api_helper/api_end_points.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart'
    show
        WebViewController,
        JavaScriptMode,
        NavigationDelegate,
        NavigationRequest,
        NavigationDecision,
        WebViewWidget;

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
    controller = WebViewController();
    controller.setBackgroundColor(Get.theme.scaffoldBackgroundColor);
    controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    controller.setNavigationDelegate(
      NavigationDelegate(
        onPageStarted: (String url) {
          debugPrint("on page started called ");
        },
        onProgress: (int progress) {
          debugPrint("progress is:-->> $progress");
          if (progress == 100) {
            isLoading = false;
          }
          setState(() {});
        },
        onPageFinished: (String url) {},
        onUrlChange: (change) async {
          debugPrint('Url change: ${change.url}');
        },
        onNavigationRequest: (NavigationRequest request) =>
            NavigationDecision.navigate,
      ),
    );
    controller.loadRequest(
      Uri.parse(
        widget.url != null
            ? widget.url ?? ''
            : widget.appBarTitle == TranslationKeys.privacyPolicies.tr
            ? ApiEndPoints.privacyUrl
            : widget.appBarTitle == TranslationKeys.termsAndCondition.tr
            ? ApiEndPoints.termsAndConditionUrl
            : 'https://www.google.com',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: widget.appBarTitle),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.colorD6FF41,
                    ),
                  )
                : WebViewWidget(controller: controller),
          ],
        ),
      ),
    );
  }
}
