import 'package:Gate01/app/data/api_helper/api_bindings.dart';
import 'package:Gate01/app/data/values/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/data/values/constants.dart';
import 'app/data/values/internationalization/translation.dart';
import 'app/data/values/styles/app_colors.dart';
import 'app/data/values/styles/dimens.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      ensureScreenSize: true,

      designSize: const Size(360, 690),
      builder: (_, _) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        child: GestureDetector(
          onTap: () {
            Utils.closeKeyboard();
          },
          child: GetMaterialApp(
            title: Constants.appName,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling, boldText: false),
              child: child ?? Dimens.box0,
            ),
            debugShowCheckedModeBanner: false,
            getPages: AppPages.routes,
            theme: ThemeData(
              fontFamily: Constants.primaryFontFamily,
              scaffoldBackgroundColor: AppColors.color121214,
              useMaterial3: false,
              bottomNavigationBarTheme: BottomNavigationBarThemeData(
                backgroundColor: AppColors.color121214,
                type: BottomNavigationBarType.fixed,
              ),
            ),
            themeMode: ThemeMode.dark,
            initialRoute: AppPages.initialRoute,
            initialBinding: ApiBindings(),
            translationsKeys: AppTranslations().keys,
            translations: AppTranslations(),
            locale:
                AppTranslations.getSelectedLocal() ??
                AppTranslations.listOfLocales[0],
            fallbackLocale: AppTranslations.listOfLocales[0],
            supportedLocales: AppTranslations.listOfLocales,
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          ),
        ),
      ),
    );
  }
}
