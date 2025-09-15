import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gate_01/app/data/values/assets.dart';
import 'package:gate_01/app/data/values/styles/app_colors.dart';
import 'package:gate_01/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    /// Set system UI style before running the app
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
    Future.delayed(Duration(milliseconds: 750), () {
      Get.offAllNamed(Routes.dashBoardView);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColoredBox(
        color: AppColors.colorD6FF41,
        child: SizedBox(
          height: Get.height,
          width: Get.width,
          child: Center(child: SvgPicture.asset(Assets.splash)),
        ),
      ),
    );
  }
}
