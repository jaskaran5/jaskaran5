import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PaymentMethodController extends GetxController {
  final cardNumber = TextEditingController();
  final cvv = TextEditingController();
  final expiryDate = TextEditingController();
}
