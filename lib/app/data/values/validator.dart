//
//
// class Validator {
//   static final Validator _singleton = Validator._internal();
//
//   factory Validator() {
//     return _singleton;
//   }
//
//   Validator._internal();
//
//   static Validator get instance => _singleton;
//
//   var error = "";
//
//   bool profileValidator({
//     required String firstName,
//     required String lastName,
//     required String phoneNumber,
//     required String age,
//     bool? termsConditionAccept,
//   }) {
//     if (firstName.isEmpty) {
//       error = AppString.enterFirstName;
//       return false;
//     } else if (lastName.isEmpty) {
//       error = AppString.enterLastName;
//       return false;
//     } else if (phoneNumber.isEmpty) {
//       error = AppString.enterYourPhoneNumber;
//       return false;
//     } else if (age.isEmpty) {
//       error = AppString.enterAge;
//       return false;
//     } else if (termsConditionAccept != true && termsConditionAccept != null) {
//       error = AppString.acceptTerms;
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   /// used for validate email. address.
//   static bool isValidEmail(String email) {
//     final RegExp regex =
//         RegExp(r"^[a-zA-Z][a-zA-Z0-9._%+-]*@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
//     return regex.hasMatch(email);
//   }
//
//   bool emailValidator({required String email}) {
//     if (email.isEmpty) {
//       error = AppString.pleaseEnterEmailAddress;
//       return false;
//     } else if (!isValidEmail(email)) {
//       error = AppString.enterValidEmail;
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   ///LOGIN VALIDATION
//   bool loginValidation({
//     required String email,
//     required String password,
//   }) {
//     if (email.isEmpty) {
//       error = AppString.pleaseEnterEmailAddress;
//       return false;
//     } else if (!isValidEmail(email)) {
//       error = AppString.enterValidEmail;
//       return false;
//     } else if (password.isEmpty) {
//       error = AppString.pleaseEnterPassword;
//       return false;
//     } else if (Utils.checkPassword(password)) {
//       error = 'Invalid email or password';
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   bool checkPassword(String password) {
//     return ((password.trim().length < 8) ||
//         (!RegExp(r'(?=.*?\d)').hasMatch(password.trim())) ||
//         (!RegExp(r'(?=.*?[!@#$&*~])').hasMatch(password.trim())));
//   }
//
//   ///Signup VALIDATION
//   bool signUpValidator(
//       {required String email,
//       required String password,
//       required String confirmPassword}) {
//     if (email.isEmpty) {
//       error = AppString.pleaseEnterEmailAddress;
//       return false;
//     } else if (!isValidEmail(email)) {
//       error = AppString.enterValidEmail;
//       return false;
//     } else if (password.isEmpty) {
//       error = AppString.pleaseEnterPassword;
//       return false;
//     } else if (checkPassword(password)) {
//       error = AppString.passwordShouldBe;
//       return false;
//     } else if (confirmPassword.isEmpty) {
//       error = AppString.pleaseEnterConfirmPassword;
//       return false;
//     } else if (password != confirmPassword) {
//       error = AppString.passwordMismatch;
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   /// OTP VALIDATION
//   bool otpVerifyValidator(String value) {
//     if (value.isEmpty) {
//       error = 'Enter otp';
//       return false;
//     } else if (value.length != 4) {
//       error = "OTP must be 4 numeric digits";
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// OTP VALIDATION
//   bool resetPasswordValidator({required String pass, required String confirm}) {
//     if (pass.isEmpty) {
//       error = 'Enter new password';
//       return false;
//     } else if (checkPassword(pass)) {
//       error = AppString.passwordShouldBe;
//       return false;
//     } else if (confirm.isEmpty) {
//       error = AppString.pleaseEnterConfirmPassword;
//       return false;
//     } else if (pass != confirm) {
//       error = AppString.passwordMismatch;
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for change password
//   bool changePasswordValidator(
//       {required String oldPass,
//       required String newPass,
//       required String confirmPass}) {
//     if (oldPass.isEmpty) {
//       error = 'Please enter old password';
//       return false;
//     } else if (!resetPasswordValidator(pass: newPass, confirm: confirmPass)) {
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for Contact and support validator.
//   bool contactAndSupportValidator({
//     required String subject,
//     required String message,
//   }) {
//     if (subject.isEmpty) {
//       error = 'Please enter subject';
//       return false;
//     } else if (message.isEmpty) {
//       error = 'Please enter message';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   final RegExp dimensionRegex = RegExp(r'^(?!0+\.?$)(?!0*\.0*$)\d*\.?\d+$');
//
//   /// used for validate the parcel post .
//   bool addParcelValidator({
//     bool isOther = false,
//     bool isPriority = false,
//     String? otherName,
//     pickUpTime,
//     dropOffTime,
//     required String width,
//     required String length,
//     required String height,
//     required String weight,
//     required String dimensDesc,
//     required String pickUpZip,
//     required String pickUpCity,
//     required String pickUpState,
//     required String pickUpAddress,
//     required String pickUpDate,
//     required String dropOffZip,
//     required String dropOffCity,
//     required String dropOffState,
//     required String dropOffAddress,
//     required String dropOffDate,
//     required String receiverName,
//     required String email,
//     required String phoneNumber,
//     required String receiverAddress,
//     required String price,
//     pickUpLat,
//     pickUpLong,
//     dropOffLat,
//     dropOffLong,
//     required List<String> images,
//   }) {
//     if (isOther && otherName == null) {
//       error = 'Please enter other parcel name';
//       return false;
//     } else if (width.isEmpty) {
//       error = 'Enter parcel width';
//       return false;
//     } else if (!dimensionRegex.hasMatch(width)) {
//       error = 'Invalid parcel width';
//       return false;
//     } else if (length.isEmpty) {
//       error = 'Enter parcel length';
//       return false;
//     } else if (!dimensionRegex.hasMatch(length)) {
//       error = 'Invalid parcel length';
//       return false;
//     } else if (height.isEmpty) {
//       error = 'Enter parcel height';
//       return false;
//     } else if (!dimensionRegex.hasMatch(height)) {
//       error = 'Invalid parcel height';
//       return false;
//     } else if (weight.isEmpty) {
//       error = 'Enter parcel weight';
//       return false;
//     } else if (!dimensionRegex.hasMatch(weight)) {
//       error = 'Invalid parcel weight';
//       return false;
//     } else if (double.parse(weight) > 30000) {
//       error = 'Enter weight up to 30Ton';
//       return false;
//     } else if (dimensDesc.isEmpty) {
//       error = 'Enter parcel dimension description';
//       return false;
//     } else if (pickUpAddress.isEmpty) {
//       error = 'Enter parcel pick up address';
//       return false;
//     } else if (pickUpCity.isEmpty) {
//       error = 'Enter parcel pick up city';
//       return false;
//     } else if (pickUpState.isEmpty) {
//       error = 'Enter parcel pick up state';
//       return false;
//     } else if (pickUpZip.isEmpty) {
//       error = 'Enter parcel pick up zipCode';
//       return false;
//     } else if (pickUpDate.isEmpty) {
//       error = 'Enter parcel pick up date';
//       return false;
//     } else if (isPriority && pickUpTime.isEmpty) {
//       error = 'Enter parcel pick up time';
//       return false;
//     } else if (dropOffAddress.isEmpty) {
//       error = 'Enter parcel drop off address';
//       return false;
//     } else if (dropOffCity.isEmpty) {
//       error = 'Enter parcel drop off city';
//       return false;
//     } else if (dropOffState.isEmpty) {
//       error = 'Enter parcel drop off state';
//       return false;
//     } else if (dropOffZip.isEmpty) {
//       error = 'Enter parcel drop off zipCode';
//       return false;
//     } else if (pickUpLat == dropOffLat && pickUpLong == dropOffLong) {
//       error =
//           'Pickup and drop-off locations cannot be the same. Please choose a different destination.';
//       return false;
//     } else if (dropOffDate.isEmpty) {
//       error = 'Enter parcel drop off date';
//       return false;
//     } else if (isPriority && dropOffTime.isEmpty) {
//       error = 'Enter parcel drop off time';
//       return false;
//     } else if (receiverName.isEmpty) {
//       error = 'Enter parcel receiver name';
//       return false;
//     } else if (email.isEmpty) {
//       error = 'Enter parcel receiver email';
//       return false;
//     } else if (!emailValidator(email: email)) {
//       return false;
//     } else if (phoneNumber.isEmpty) {
//       error = 'Enter parcel receiver phone number.';
//       return false;
//     } else if (receiverAddress.isEmpty) {
//       error = 'Enter parcel receiver address.';
//       return false;
//     } else if (price.isEmpty) {
//       error = 'Enter package price';
//       return false;
//     } else if (!dimensionRegex.hasMatch(price)) {
//       error = 'Invalid parcel price';
//       return false;
//     } else if (images.isEmpty) {
//       error = 'Please select at least 1 parcel image';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for validate trip post.
//   bool addTripValidator({
//     required String registrationNumber,
//     required bool isOtherMode,
//     String? vehicleName,
//     required String pickUpZip,
//     required String pickUpCity,
//     required String pickUpState,
//     required String pickUpAddress,
//     required String pickUpDate,
//     required String dropOffZip,
//     required String dropOffCity,
//     required String dropOffState,
//     required String dropOffAddress,
//     required String dropOffDate,
//     required String price,
//     required String weight,
//     pickUpLat,
//     pickUpLong,
//     dropOffLat,
//     dropOffLong,
//   }) {
//     if (vehicleName == null) {
//       error = 'Enter vehicle name';
//       return false;
//     } else if (registrationNumber.isEmpty && !isOtherMode) {
//       error = 'Enter vehicle registration Number';
//       return false;
//     } else if (pickUpAddress.isEmpty) {
//       error = 'Enter trip pick up address';
//       return false;
//     } else if (pickUpCity.isEmpty) {
//       error = 'Enter trip pick up city';
//       return false;
//     } else if (pickUpState.isEmpty) {
//       error = 'Enter trip pick up state';
//       return false;
//     } else if (pickUpZip.isEmpty) {
//       error = 'Enter trip pick up zipCode';
//       return false;
//     } else if (pickUpDate.isEmpty) {
//       error = 'Enter trip pick up date';
//       return false;
//     } else if (dropOffAddress.isEmpty) {
//       error = 'Enter trip drop off address';
//       return false;
//     } else if (dropOffCity.isEmpty) {
//       error = 'Enter trip drop off city';
//       return false;
//     } else if (dropOffState.isEmpty) {
//       error = 'Enter trip drop off state';
//       return false;
//     } else if (dropOffZip.isEmpty) {
//       error = 'Enter trip drop off zipCode';
//       return false;
//     } else if (pickUpLat == dropOffLat && pickUpLong == dropOffLong) {
//       error =
//           'Pickup and drop-off locations cannot be the same. Please choose a different destination.';
//       return false;
//     } else if (dropOffDate.isEmpty) {
//       error = 'Enter trip drop off date';
//       return false;
//     } else if (weight.isEmpty) {
//       error = 'Weight cannot be empty';
//       return false;
//     } else if (!dimensionRegex.hasMatch(weight)) {
//       error = 'Invalid trip weight';
//       return false;
//     } else if (double.parse(weight) > 30000) {
//       error = 'Enter weight up to 30Ton';
//       return false;
//     } else if (price.isEmpty) {
//       error = 'Price must not be empty';
//       return false;
//     } else if (!dimensionRegex.hasMatch(price)) {
//       error = 'Invalid trip price';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for bank detail validator.
//   bool bankDetailValidator({
//     required String bankName,
//     required String accountHolderName,
//     required String accountNumber,
//     required String accountType,
//     required String documentNumber,
//   }) {
//     if (bankName.isEmpty) {
//       error = 'Please select the bank name';
//       return false;
//     } else if (accountHolderName.isEmpty) {
//       error = 'Please enter the account holder name';
//       return false;
//     } else if (accountNumber.isEmpty) {
//       error = 'Please enter the account number';
//       return false;
//     } else if (documentNumber.isEmpty) {
//       error = 'Please enter the document number';
//       return false;
//     } else if (accountType.isEmpty) {
//       error = 'Please select the account type';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for card detail validator.
//   bool cardDetailValidator({
//     required String accountHolderName,
//     required String accountNumber,
//     required String cvv,
//     required String expiryDate,
//   }) {
//     if (accountHolderName.isEmpty) {
//       error = 'Please enter the card holder name';
//       return false;
//     } else if (accountNumber.isEmpty) {
//       error = 'Please enter the card number';
//       return false;
//     } else if (expiryDate.isEmpty) {
//       error = 'Please select the expiry date';
//       return false;
//     } else if (cvv.isEmpty) {
//       error = 'Please enter the cvv number';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for Get Pdf validator.
//   bool vehicleDetailValidator({
//     required String vehiclePdf,
//     required String vehicleName,
//     required String vehicleNumber,
//     required String insurancePdf,
//     required String address,
//     required String criminal,
//     required String bankProof,
//     required String transportType,
//     bool? accept,
//   }) {
//     if (vehicleName.isEmpty) {
//       error = 'Please enter vehicle model';
//       return false;
//     } else if (vehicleNumber.isEmpty &&
//         transportType != TransPortModes.other.transPortModeTitle) {
//       error = 'Please enter vehicle number';
//       return false;
//     } else if (vehiclePdf.isEmpty) {
//       error = 'Please upload the vehicle document';
//       return false;
//     } else if (insurancePdf.isEmpty) {
//       error = 'Please upload the insurance document';
//       return false;
//     } else if (address.isEmpty) {
//       error = 'Please upload the address document';
//       return false;
//     } else if (criminal.isEmpty) {
//       error = 'Please upload the criminal report document';
//       return false;
//     } else if (bankProof.isEmpty) {
//       error = 'Please upload the bank proof document';
//       return false;
//     } else if (accept != null && accept != true) {
//       error = 'Please accept the privacy and terms conditions.';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
//
//   /// used for validate the documents.
//   bool documentValidator({
//     required String passPort,
//     required String drFront,
//     required String drBack,
//   }) {
//     if (passPort.isEmpty) {
//       error = 'Please select your passport image';
//       return false;
//     } else if (drFront.isEmpty) {
//       error = 'Please select your driving license front image';
//       return false;
//     } else if (drBack.isEmpty) {
//       error = 'Please select your driving license back image';
//       return false;
//     } else {
//       error = '';
//       return true;
//     }
//   }
// }
