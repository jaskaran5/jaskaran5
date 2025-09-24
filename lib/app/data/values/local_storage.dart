import 'package:get_storage/get_storage.dart';

class LocalStorage {
  LocalStorage._();
  static final LocalStorage _instance = LocalStorage._();

  /// Public accessor to the instance.
  static LocalStorage get instance => _instance;

  final box = GetStorage();

  /// used to write
  void write({required String keyName, dynamic value}) async {
    await box.write(keyName, value);
  }

  /// used to get the value
  T? getValue<T>({required String keyName}) {
    return box.read<T>(keyName);
  }

  /// remove the particular value
  void removeValue({required String keyName}) async {
    await box.remove(keyName);
  }

  /// delete whole values
  void removeAllValue() async {
    await box.erase();
  }

  /// have data or not.
  Future<bool> hasData({required String keyName}) async {
    return box.hasData(keyName);
  }
}
