import 'dart:typed_data';

import 'package:hive/hive.dart';

class HiveService {
  static final _box = Hive.box('users');
  static final _authBox = Hive.box('auth');

  /// REGISTER
  static Future<bool> register({
    required String mobile,
    required String password,
    Uint8List? imageBytes,
    required String name,
  }) async {
    if (_box.containsKey(mobile)) {
      return false; // user already exists
    }
    Map<String, dynamic> userData = {
      "mobile": mobile,
      "password": password,
      "name": name,
    };
    if (imageBytes != null) {
      userData["imageBytes"] = imageBytes;
    }
    await _box.put(mobile, userData);
    await _authBox.put('currentUser', mobile);
    return true;
  }

  /// LOGIN
  static bool login({required String mobile, required String password}) {
    if (!_box.containsKey(mobile)) return false;

    final user = _box.get(mobile);
    if (user['password'] == password) {
      _authBox.put('currentUser', mobile);
      return true;
    }
    return false;
  }

  static void logout() async {
    await _authBox.delete('currentUser');
  }

  static Future<void> deleteUser(String mobile) async {
    await _box.delete(mobile);
    final currentUser = _authBox.get('currentUser');
    if (currentUser == mobile) {
      await _authBox.delete('currentUser');
    }
  }
}
