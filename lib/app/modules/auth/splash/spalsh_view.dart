import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../data/values/constants.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late final AnimationController _lottieController;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  bool showText = false;
  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
    animation();

    /// Fade animation controller for text fade-in
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250), // Slow fade duration
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_fadeController);

    navigateToScreen();
  }

  /// used for the animation
  Future<void> animation() async {
    _lottieController = AnimationController(vsync: this);

    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          showText = true;
        });
        _fadeController.forward(); // Start fade-in animation
      }
    });
  }

  /// used for the navigation
  void navigateToScreen() async {
    Future.delayed(Duration(seconds: 4), () {
      final isLogin = LocalStorage.instance.getValue<bool?>(
        keyName: Constants.isLogin,
      );
      if (isLogin != null && isLogin == true) {
        Get.offAllNamed(Routes.dashBoardView);
      } else {
        Get.offAllNamed(Routes.onBoardView);
      }
    });
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorD6FF41,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              Assets.animation,
              controller: _lottieController,
              height: Dimens.twoHundredTwenty,
              width: Dimens.twoHundredTwenty,
              alignment: Alignment.center,
              repeat: false,
              onLoaded: (composition) {
                /// Set the duration to the animation controller
                _lottieController.duration = composition.duration;
                _lottieController.forward();
              },
            ),
            Visibility(
              visible: showText,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: AppText(
                  text: Constants.appName.toUpperCase(),
                  color: AppColors.color191917,
                  maxLines: 1,
                  fontWeight: FontWeight.w800,
                  fontSize: Dimens.thirtyEight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
