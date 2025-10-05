import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurePreferences {
  SecurePreferences._internal()
      : _storage = const FlutterSecureStorage(
          aOptions: AndroidOptions(
            encryptedSharedPreferences: true,
          ),
          iOptions: IOSOptions(
            accessibility: KeychainAccessibility.first_unlock_this_device,
          ),
        );

  static final SecurePreferences instance = SecurePreferences._internal();

  final FlutterSecureStorage _storage;

  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyToken = 'auth_token';

  Future<void> setIsLoggedIn(bool value) async {
    await _storage.write(
      key: _keyIsLoggedIn,
      value: value ? 'true' : 'false',
    );
  }

  Future<bool> getIsLoggedIn() async {
    final stored = await _storage.read(key: _keyIsLoggedIn);
    if (stored == null) return false;
    return stored.toLowerCase() == 'true';
  }

  Future<void> clearIsLoggedIn() async {
    await _storage.delete(key: _keyIsLoggedIn);
  }

  Future<void> setToken(String token) async {
    await _storage.write(key: _keyToken, value: token);
  }

  Future<String?> getToken() async {
    return _storage.read(key: _keyToken);
  }

  Future<void> clearToken() async {
    await _storage.delete(key: _keyToken);
  }
}


