
import 'package:get_storage/get_storage.dart';

const String tokenKey = "tokenKey";
const String userId = 'userId';
const String langueId = 'langueId';

class LocalStorage {
  static Future saveToken(String token) async {
    final box = GetStorage();
    await box.write(tokenKey, token);
  }

  static String? getToken() {
    return GetStorage().read(tokenKey);
  }

  ///////////

  static Future saveUserId(int userIdd) async {
    final box = GetStorage();
    await box.write(userId, userIdd);
  }

  static int getUserId() {
    return GetStorage().read(userId) ?? 0;
  }

  ///////////

  static Future saveLangueId(int langueIdd) async {
    final box = GetStorage();
    await box.write(langueId, langueIdd);
  }

  static int getLangueId() {
    return GetStorage().read(langueId) ?? 0;
  }

  static Future<void> logout() async {
    final box = GetStorage();
    await box.remove(tokenKey);
    await box.remove(userId);
    await box.remove(langueId);
  }
}
