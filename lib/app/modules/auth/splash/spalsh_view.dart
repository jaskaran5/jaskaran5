import 'package:Gate01/app/data/values/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/data/values/assets.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:Gate01/app/routes/app_pages.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../data/values/constants.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late final AnimationController _lottieController;
  late final AnimationController _textController;
  late final Animation<Offset> _offsetAnimation;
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

    navigateToScreen();
  }

  /// used for the animation
  Future<void> animation() async {
    _lottieController = AnimationController(vsync: this);

    _textController = AnimationController(
      duration: const Duration(milliseconds: 850),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 5.0), // Start below the position
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    /// Listen for Lottie animation completion
    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          showText = true;
        });

        /// Start text animation after Lottie finishes
        _textController.forward();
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
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorD6FF41,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: Dimens.ten,
          children: [
            SvgPicture.asset(Assets.splash),
            // Lottie.asset(
            //   Assets.animation,
            //   controller: _lottieController,
            //   height: Dimens.twoHundredTwenty,
            //   width: Dimens.twoHundredTwenty,
            //   alignment: Alignment.center,
            //   repeat: false,
            //   onLoaded: (composition) {
            //     /// Set the duration to the animation controller
            //     _lottieController.duration = composition.duration;
            //     _lottieController.forward();
            //   },
            // ),
            // if (showText)
            SlideTransition(
              position: _offsetAnimation,
              child: AppText(
                text: Constants.appName.toUpperCase(),
                color: AppColors.color191917,
                maxLines: 1,
                fontWeight: FontWeight.w800,
                fontSize: Dimens.thirtyEight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
