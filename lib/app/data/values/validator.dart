import 'package:Gate01/app/data/values/internationalization/translation_keys.dart';
import 'package:get/get.dart';

class Validator {
  static final Validator _singleton = Validator._internal();

  factory Validator() {
    return _singleton;
  }

  Validator._internal();

  static Validator get instance => _singleton;

  var error = "";

  /// used for validate email. address.
  static bool isValidEmail(String email) {
    final RegExp regex = RegExp(
      r"^[a-zA-Z][a-zA-Z0-9._%+-]*@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return regex.hasMatch(email);
  }

  /// email validator.
  bool emailValidator({required String email}) {
    if (email.isEmpty) {
      error = TranslationKeys.emailRequired.tr;
      return false;
    } else if (!isValidEmail(email)) {
      error = TranslationKeys.enterValidEmailAddress.tr;
      return false;
    } else {
      error = '';
      return true;
    }
  }

  /// check password.
  bool checkPassword(String password) {
    final hasMinLength = password.length >= 8;
    final hasNumber = RegExp(r'\d').hasMatch(password);
    final hasSpecialChar = RegExp(r'[!@#$&*~]').hasMatch(password);

    return hasMinLength && hasNumber && hasSpecialChar;
  }

  /// Password validator.
  bool passwordValidator({required String password}) {
    if (password.isEmpty) {
      error = TranslationKeys.passwordRequired.tr;
      return false;
    } else if (!checkPassword(password)) {
      error = TranslationKeys.passwordMustBeAtLeast.tr;
      return false;
    } else {
      error = '';
      return true;
    }
  }

  ///LOGIN VALIDATION
  bool loginValidation({required String email, required String password}) {
    if (!emailValidator(email: email)) {
      return false;
    } else if (!passwordValidator(password: password)) {
      return false;
    } else {
      return true;
    }
  }

  ///Signup VALIDATION
  bool signUpValidator({
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (!emailValidator(email: email)) {
      return false;
    } else if (!passwordValidator(password: password)) {
      return false;
    } else if (confirmPassword.isEmpty) {
      error = TranslationKeys.confirmPasswordRequired.tr;
      return false;
    } else if (password != confirmPassword) {
      error = TranslationKeys.passwordDoNotMatch.tr;
      return false;
    } else {
      return true;
    }
  }

  ///LOGIN VALIDATION
  bool otpValidation({required String otp}) {
    if (otp.isEmpty) {
      error = TranslationKeys.pleaseEnterOtp.tr;
      return false;
    } else if (otp.length < 4) {
      error = TranslationKeys.otpMustContain.tr;
      return false;
    } else {
      return true;
    }
  }

  /// create password validator
  bool createPasswordValidator({
    required String newPass,
    required String confirmPass,
  }) {
    if (newPass.isEmpty) {
      error = TranslationKeys.newPasswordRequired.tr;
      return false;
    } else if (!checkPassword(newPass)) {
      error = TranslationKeys.passwordMustBeAtLeast.tr;
      return false;
    } else if (confirmPass.isEmpty) {
      error = TranslationKeys.confirmPasswordRequired.tr;
      return false;
    } else if (newPass != confirmPass) {
      error = TranslationKeys.passwordDoNotMatch.tr;
      return false;
    } else {
      error = '';
      return true;
    }
  }

  /// used for change password
  bool changePasswordValidator({
    required String oldPass,
    required String newPass,
    required String confirmPass,
  }) {
    if (oldPass.isEmpty) {
      error = TranslationKeys.pleaseEnterYourCurrentPassword.tr;
      return false;
    } else if (!createPasswordValidator(
      newPass: newPass,
      confirmPass: confirmPass,
    )) {
      return false;
    } else {
      error = '';
      return true;
    }
  }

  /// used for Contact and support validator.
  bool contactAndSupportValidator({
    required String email,
    required String subject,
    required String message,
  }) {
    if (email.isEmpty) {
      error = TranslationKeys.pleaseEnterYourEmail.tr;
      return false;
    } else if (!isValidEmail(email)) {
      error = TranslationKeys.pleaseEnterValidEmail.tr;
      return false;
    } else if (subject.isEmpty) {
      error = TranslationKeys.pleaseEnterSubject.tr;
      return false;
    } else if (message.isEmpty) {
      error = TranslationKeys.pleaseEnterMessage.tr;
      return false;
    } else {
      error = '';
      return true;
    }
  }
  // bool profileValidator({
  //   required String firstName,
  //   required String lastName,
  //   required String phoneNumber,
  //   required String age,
  //   bool? termsConditionAccept,
  // }) {
  //   if (firstName.isEmpty) {
  //     error = AppString.enterFirstName;
  //     return false;
  //   } else if (lastName.isEmpty) {
  //     error = AppString.enterLastName;
  //     return false;
  //   } else if (phoneNumber.isEmpty) {
  //     error = AppString.enterYourPhoneNumber;
  //     return false;
  //   } else if (age.isEmpty) {
  //     error = AppString.enterAge;
  //     return false;
  //   } else if (termsConditionAccept != true && termsConditionAccept != null) {
  //     error = AppString.acceptTerms;
  //     return false;
  //   } else {
  //     return true;
  //   }
  // }
}
