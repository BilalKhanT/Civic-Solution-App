import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurePreferences {
  bool isLoggedInCached = false;
  String userNameCached = '';
  String homeNumberCached = '';
  String homeCodeCached = '';
  String societyCached = '';
  String streetCached = '';

  static Future<void> init() async {
    final instance = SecurePreferences.instance;
    final isLoggedInStr = await instance.storage.read(key: keyIsLoggedIn);
    instance.isLoggedInCached = (isLoggedInStr?.toLowerCase() == 'true');
    instance.userNameCached =
        await instance.storage.read(key: keyUserName) ?? 'Bilal Khan';
    instance.homeNumberCached =
        await instance.storage.read(key: keyHomeNumber) ?? '702';
    instance.homeCodeCached =
        await instance.storage.read(key: keyHomeCode) ?? 'IH';
    instance.societyCached =
        await instance.storage.read(key: keySociety) ??
        'The Falcon Malir, Karachi';
    instance.streetCached = await instance.storage.read(key: keyStreet) ?? '15';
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
  static const String keyHomeNumber = 'home_number';
  static const String keySociety = 'society';
  static const String keyStreet = 'street';
  static const String keyHomeCode = 'home_code';
  static const String keyUserId = 'user_id';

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

  void setHomeNumber(String number) {
    homeNumberCached = number;
    unawaited(storage.write(key: keyHomeNumber, value: number));
  }

  String getHomeNumber() {
    return homeNumberCached;
  }

  void setHomeCode(String code) {
    homeCodeCached = code;
    unawaited(storage.write(key: keyHomeCode, value: code));
  }

  String getHomeCode() {
    return homeCodeCached;
  }

  void setSociety(String society) {
    societyCached = society;
    unawaited(storage.write(key: keySociety, value: society));
  }

  String getSociety() {
    return societyCached;
  }

  void setStreet(String street) {
    streetCached = street;
    unawaited(storage.write(key: keyStreet, value: street));
  }

  String getStreet() {
    return streetCached;
  }

  Future<void> clearPreferences() async {
    isLoggedInCached = false;
    userNameCached = '';
    homeNumberCached = '';
    homeCodeCached = '';
    societyCached = '';
    await (storage.delete(key: keyIsLoggedIn));
    await (storage.delete(key: keyUserName));
    await (storage.delete(key: keyHomeNumber));
    await (storage.delete(key: keyHomeCode));
    await (storage.delete(key: keySociety));
    await storage.delete(key: keyToken);
    await (storage.delete(key: keyUserId));
  }
}
