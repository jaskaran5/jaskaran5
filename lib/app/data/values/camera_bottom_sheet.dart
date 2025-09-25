import 'dart:io';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/data/values/styles/app_colors.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../common/widgets/app_text.dart';

class CameraBottomSheetView extends StatelessWidget {
  const CameraBottomSheetView({
    super.key,
    required this.onGetImage,
    this.title,
  });
  final Function(CroppedFile? value) onGetImage;
  final String? title;

  /// used to get the image .
  static Future<CroppedFile?> getImage({
    int source = 1,
    CameraDevice? cameraView,
  }) async {
    CroppedFile? croppedFile;
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: source == 1 ? ImageSource.camera : ImageSource.gallery,
      preferredCameraDevice: cameraView ?? CameraDevice.rear,
      imageQuality: 100,
    );

    if (pickedFile != null) {
      final image = File(pickedFile.path);

      croppedFile = await ImageCropper().cropImage(
        compressQuality: 40,
        sourcePath: image.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: TranslationKeys.cropper.tr,
            toolbarColor: Colors.green,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: TranslationKeys.cropper.tr,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
        ],
      );
    }

    return croppedFile;
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(Dimens.fifteen),
        topRight: Radius.circular(Dimens.fifteen),
      ),
      child: Padding(
        padding: Dimens.edgeInsetsSH12,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: Dimens.fifteen,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.color313136,
                borderRadius: BorderRadius.circular(Dimens.fifteen),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () async {
                      Get.back();
                      await getImage().then((v) {
                        if (v != null) {
                          onGetImage(v);
                        }
                      });
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets24,
                      child: AppText(
                        text: TranslationKeys.camera.tr,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600,
                        fontSize: Dimens.sixteen,
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.color3B3B3B,
                    height: Dimens.two,
                    thickness: Dimens.two,
                  ),
                  InkWell(
                    onTap: () async {
                      Get.back();
                      await getImage(source: 2).then((v) {
                        if (v != null) {
                          onGetImage(v);
                        }
                      });
                    },
                    child: Padding(
                      padding: Dimens.edgeInsets24,
                      child: AppText(
                        text: TranslationKeys.gallery.tr,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600,
                        fontSize: Dimens.sixteen,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () async {
                Get.back();
              },
              child: Container(
                padding: Dimens.edgeInsets24,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.color313136,
                  borderRadius: BorderRadius.circular(Dimens.fifteen),
                ),
                child: AppText(
                  text: TranslationKeys.close.tr,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w600,
                  fontSize: Dimens.sixteen,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
