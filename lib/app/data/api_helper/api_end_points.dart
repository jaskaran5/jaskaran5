abstract class ApiEndPoints {
  static final String baseUrl = "https://manish.parastechnologies.in/gate01/";
  static final String apiUrl = "${baseUrl}api/v1/";
  static final String register = "users/register";
  static final String login = "users/login";
  static final String forgotPassword = "users/forgot/password/mail";
  static final String verifyOtp = "users/verify/otp";
  static final String resetPassword = "users/reset/password";
  static final String reSentOtp = "users/resend/otp";
  static final String logOut = "users/logout";
  static final String deleteAccount = "users/account/delete";
  static final String createProfile = "users/profile/create";
  static final String editProfile = "users/profile/update";
}
