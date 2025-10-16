abstract class ApiEndPoints {
  static final String baseUrl = "https://manish.parastechnologies.in/gate01/";
  static final String apiUrl = "${baseUrl}api/v1/";
  static final String imageBaseUrl = "${baseUrl}storage/app/public/users/";
  static final String propertyImageBaseUrl =
      "${baseUrl}storage/app/public/properties/";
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
  static final String getProfile = "users/detail";
  static final String changePassword = "users/password/change";
  static final String termsAndConditionUrl = "${baseUrl}terms";
  static final String privacyUrl = "${baseUrl}privacy";
  static final String changeNotification = "users/notification/change";
  static final String contactUS = "home/contactus";
  static final String changeLanguage = "users/language/change";
  static final String getPreference = "users/property/preference/detail";
  static final String postPreference = "users/property/preference/add";
  static final String getProperties = "home/properties";
  static final String favoriteLists = "users/property/favourite/list";
  static final String likeUnlikeProperty = "users/property/favourite/add";
  static final String mapData = "home/properties/nearby";
  static final String getPropertyDetail = "home/property/detail/";
  static final String getPropertyTypes = "home/properties/types";
}
