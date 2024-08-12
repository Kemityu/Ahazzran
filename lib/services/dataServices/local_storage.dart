import 'package:get_storage/get_storage.dart';

const String tokenKey = "tokenKey";

class LocalStorage {
  static Future saveToken(String token) async {
    final box = GetStorage();
    await box.write(tokenKey, token);
  }

  static String? getToken(){
   return GetStorage().read(tokenKey);
  }
}
