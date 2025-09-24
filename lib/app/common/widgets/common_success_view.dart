import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:Gate01/app/common/widgets/app_text.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

class CommonSuccessView extends StatefulWidget {
  const CommonSuccessView({
    super.key,
    required this.successSvgPath,
    required this.title,
    required this.subtitle,
    required this.redirectionViewPath,
  });
  final String successSvgPath;
  final String title;
  final String subtitle;
  final String redirectionViewPath;

  @override
  State<CommonSuccessView> createState() => _CommonSuccessViewState();
}

class _CommonSuccessViewState extends State<CommonSuccessView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      if (widget.redirectionViewPath.isNotEmpty) {
        Get.offAllNamed(widget.redirectionViewPath);
      } else {
        Get.close(2);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: Dimens.edgeInsets20,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: Dimens.oneHundredFifty,
                  width: Dimens.oneHundredFifty,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.colorD6FF41.withValues(alpha: .06),
                        blurRadius: Dimens.twenty,
                      ),
                      BoxShadow(
                        color: AppColors.colorD6FF41.withValues(alpha: .08),
                        blurRadius: Dimens.twenty,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    widget.successSvgPath,
                    height: Dimens.ninety,
                    width: Dimens.ninety,
                  ),
                ),
                Dimens.boxH34,
                AppText(
                  text: widget.title,
                  fontSize: Dimens.thirty,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                ),
                Dimens.boxH16,
                AppText(
                  text: widget.subtitle,
                  fontSize: Dimens.sixteen,
                  fontWeight: FontWeight.w500,
                  color: AppColors.colorA2A2A2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
