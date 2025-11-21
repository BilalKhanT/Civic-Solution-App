import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurePreferences {
  bool isLoggedInCached = false;
  String userNameCached = '';
  String houseCached = '';
  String cardDateCached = '';
  String roleCached = '';

  static Future<void> init() async {
    final instance = SecurePreferences.instance;
    final isLoggedInStr = await instance.storage.read(key: keyIsLoggedIn);
    instance.isLoggedInCached = (isLoggedInStr?.toLowerCase() == 'true');
    instance.userNameCached =
        await instance.storage.read(key: keyUserName) ?? '';
    instance.houseCached = await instance.storage.read(key: keyHouse) ?? '';
    instance.cardDateCached = await instance.storage.read(key: keyCardDate) ?? '2025-10-05T03:25:39.897z';
    instance.roleCached = await instance.storage.read(key: keyRole) ?? '';
  }

  SecurePreferences._internal()
    : storage = const FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      );

  static final SecurePreferences instance = SecurePreferences._internal();

  final FlutterSecureStorage storage;

  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyToken = 'auth_token';
  static const String keyUserName = 'user_name';
  static const String keyHouse = 'house';
  static const String keyCardDate = 'card-date';
  static const String keyRole = 'role';
  static const String keyUserId = 'user-id';

  void setIsLoggedIn(bool value) {
    isLoggedInCached = value;
    unawaited(
      storage.write(key: keyIsLoggedIn, value: value ? 'true' : 'false'),
    );
  }

  bool getIsLoggedIn() {
    return isLoggedInCached;
  }

  Future<void> setToken(String token) async {
    await storage.write(key: keyToken, value: token);
  }

  Future<String?> getToken() async {
    return storage.read(key: keyToken);
  }

  Future<void> setUserId(String id) async {
    await storage.write(key: keyUserId, value: id);
  }

  Future<String?> getUserId() async {
    return storage.read(key: keyUserId);
  }

  void setUserName(String name) {
    userNameCached = name;
    unawaited(storage.write(key: keyUserName, value: name));
  }

  String getUserName() {
    return userNameCached;
  }

  void setHouse(String house) {
    houseCached = house;
    unawaited(storage.write(key: keyHouse, value: house));
  }

  String getHouse() {
    return houseCached;
  }

  void setCardDate(String date) {
    cardDateCached = date;
    unawaited(storage.write(key: keyCardDate, value: date));
  }

  String getCardDate() {
    return cardDateCached;
  }

  void setRole(String role) {
    roleCached = role;
    unawaited(storage.write(key: keyRole, value: role));
  }

  String getRole() {
    return roleCached;
  }

  Future<void> clearPreferences() async {
    isLoggedInCached = false;
    userNameCached = '';
    houseCached = '';
    cardDateCached = '';
    roleCached = '';
    await (storage.delete(key: keyIsLoggedIn));
    await (storage.delete(key: keyUserName));
    await (storage.delete(key: keyHouse));
    await (storage.delete(key: keyCardDate));
    await (storage.delete(key: keyRole));
    await storage.delete(key: keyToken);
    await (storage.delete(key: keyUserId));
  }
}
