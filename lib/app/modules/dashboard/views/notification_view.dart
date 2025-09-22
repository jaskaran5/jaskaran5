import 'package:flutter/material.dart';
import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:Gate01/app/common/widgets/custom_app_bar_widget.dart';
import 'package:Gate01/app/common/widgets/custom_notification_tile.dart';
import 'package:Gate01/app/data/values/styles/dimens.dart';
import 'package:get/get.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(
        titlePadding: Dimens.edgeInsets0.copyWith(left: Dimens.thirty),
        title: TranslationKeys.notifications.tr,
      ),
      body: SafeArea(
        child: Padding(
          padding: Dimens.edgeInsets20.copyWith(bottom: Dimens.zero),
          child: ListView.builder(
            itemCount: 10,
            physics: AlwaysScrollableScrollPhysics(),
            padding: Dimens.edgeInsets0,
            itemBuilder: (context, index) => Padding(
              padding: Dimens.edgeInsets0.copyWith(bottom: Dimens.eighteen),
              child: CustomNotificationTile(
                title: 'Lorem ipsum dolor',
                subTitle: 'Lorem ipsum dolor sit.Lorem ipsum',
                time: '1h ago',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
