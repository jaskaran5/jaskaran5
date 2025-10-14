import 'package:Gate01/app/modules/auth/forgot_password/forgot_password_binding.dart';
import 'package:Gate01/app/modules/auth/forgot_password/forgot_password_view.dart';
import 'package:Gate01/app/modules/auth/forgot_password/views/create_password_view.dart';
import 'package:Gate01/app/modules/auth/forgot_password/views/otp_view.dart';
import 'package:Gate01/app/modules/auth/login/login_binding.dart';
import 'package:Gate01/app/modules/auth/login/login_view.dart';
import 'package:Gate01/app/modules/auth/onboard/get_start_view.dart';
import 'package:Gate01/app/modules/auth/onboard/on_board_view.dart';
import 'package:Gate01/app/modules/auth/onboard/onboard_binding.dart';
import 'package:Gate01/app/modules/auth/payment_method/payment_method_binding.dart';
import 'package:Gate01/app/modules/auth/payment_method/payment_method_view.dart';
import 'package:Gate01/app/modules/auth/property_prefrence/property_preference_bindings.dart';
import 'package:Gate01/app/modules/auth/signup/sign_up_binding.dart';
import 'package:Gate01/app/modules/auth/signup/sign_up_view.dart';
import 'package:Gate01/app/modules/auth/susbcription/choose_plan_view.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_bindings.dart';
import 'package:Gate01/app/modules/dashboard/dashboard_view.dart';
import 'package:Gate01/app/modules/property/property_detail_bindings.dart';
import 'package:Gate01/app/modules/property/property_detail_view.dart';
import 'package:Gate01/app/modules/settings/views/change_language_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

import '../modules/auth/create_profile/create_profile_binding.dart';
import '../modules/auth/create_profile/create_profile_view.dart';
import '../modules/auth/property_prefrence/property_preference_view.dart';
import '../modules/auth/splash/spalsh_view.dart';
import '../modules/dashboard/views/filter_view.dart';
import '../modules/dashboard/views/notification_view.dart';
import '../modules/settings/setting_bindings.dart';
import '../modules/auth/forgot_password/views/change_password_view.dart';
import '../modules/settings/views/contact_us_view.dart';
import '../modules/settings/views/my_profile_view.dart';

part 'app_routes.dart';

abstract class AppPages {
  const AppPages._();

  static final initialRoute = Routes.splash;
  static const transition = Transition.fadeIn;
  static const transitionDuration = Duration(milliseconds: 300);
  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.onBoardView,
      page: () => const OnBoardView(),
      transition: transition,
      binding: OnBoardBinding(),
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.getStartView,
      page: () => const GetStartView(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.loginView,
      page: () => const LogInView(),
      binding: LogInBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.signUpView,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.forgotPasswordView,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.otpView,
      page: () => const OtpView(),
      binding: ForgotPasswordBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.createPasswordView,
      page: () => const CreatePasswordView(),
      binding: ForgotPasswordBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.createProfileView,
      page: () => const CreateProfileView(),
      binding: CreateProfileBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.choosePlanView,
      page: () => const ChoosePlanView(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.paymentMethodView,
      page: () => const PaymentMethodView(),
      binding: PaymentMethodBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.propertyPreferenceView,
      page: () => const PropertyPreferenceView(),
      binding: PropertyPreferenceBindings(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.dashBoardView,
      page: () => const DashboardView(),
      bindings: [DashBoardBindings(), SettingBindings()],
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.notificationView,
      page: () => const NotificationView(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.propertyDetailView,
      page: () => PropertyDetailView(),
      binding: PropertyDetailBindings(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.myProfileView,
      page: () => MyProfileView(),
      transition: transition,
      binding: SettingBindings(),
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.changeLanguageView,
      page: () => ChangeLanguageView(),
      binding: OnBoardBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.changePasswordView,
      page: () => ChangePasswordView(),
      binding: ForgotPasswordBinding(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.filterView,
      page: () => FilterView(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
    GetPage(
      name: Routes.contactUsView,
      page: () => ContactUsView(),
      binding: SettingBindings(),
      transition: transition,
      transitionDuration: transitionDuration,
    ),
  ];
}
