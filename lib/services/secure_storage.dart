import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../core/constants/app_constants.dart';
import '../core/exceptions/app_exceptions.dart';
import 'logger_service.dart';

class SecureStorage {
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static SharedPreferences? _prefs;

  // Initialize shared preferences
  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      LoggerService.info('SecureStorage initialized successfully');
    } catch (e) {
      LoggerService.error('Failed to initialize SecureStorage', e);
      throw StorageException('Failed to initialize storage');
    }
  }

  // Store authentication token securely
  static Future<void> storeAuthToken(String token) async {
    try {
      await _secureStorage.write(key: AppConstants.authTokenKey, value: token);
      LoggerService.info('Auth token stored successfully');
    } catch (e) {
      LoggerService.error('Failed to store auth token', e);
      throw SecureStorageException('Failed to store authentication token');
    }
  }

  // Store refresh token securely
  static Future<void> storeRefreshToken(String token) async {
    try {
      await _secureStorage.write(
        key: AppConstants.refreshTokenKey,
        value: token,
      );
      LoggerService.info('Refresh token stored successfully');
    } catch (e) {
      LoggerService.error('Failed to store refresh token', e);
      throw SecureStorageException('Failed to store refresh token');
    }
  }

  // Retrieve authentication token
  static Future<String?> getAuthToken() async {
    try {
      final token = await _secureStorage.read(key: AppConstants.authTokenKey);
      LoggerService.debug(
        'Auth token retrieved: ${token != null ? 'Found' : 'Not found'}',
      );
      return token;
    } catch (e) {
      LoggerService.error('Failed to retrieve auth token', e);
      return null;
    }
  }

  // Retrieve refresh token
  static Future<String?> getRefreshToken() async {
    try {
      final token = await _secureStorage.read(
        key: AppConstants.refreshTokenKey,
      );
      LoggerService.debug(
        'Refresh token retrieved: ${token != null ? 'Found' : 'Not found'}',
      );
      return token;
    } catch (e) {
      LoggerService.error('Failed to retrieve refresh token', e);
      return null;
    }
  }

  // Store user profile data
  static Future<void> storeUserProfile(Map<String, dynamic> profile) async {
    try {
      final profileJson = jsonEncode(profile);
      await _secureStorage.write(
        key: AppConstants.userProfileKey,
        value: profileJson,
      );
      LoggerService.info('User profile stored successfully');
    } catch (e) {
      LoggerService.error('Failed to store user profile', e);
      throw SecureStorageException('Failed to store user profile');
    }
  }

  // Retrieve user profile data
  static Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final profileJson = await _secureStorage.read(
        key: AppConstants.userProfileKey,
      );
      if (profileJson != null) {
        final profile = jsonDecode(profileJson) as Map<String, dynamic>;
        LoggerService.debug('User profile retrieved successfully');
        return profile;
      }
      return null;
    } catch (e) {
      LoggerService.error('Failed to retrieve user profile', e);
      return null;
    }
  }

  // Clear all authentication data
  static Future<void> clearAuthData() async {
    try {
      await _secureStorage.delete(key: AppConstants.authTokenKey);
      await _secureStorage.delete(key: AppConstants.refreshTokenKey);
      await _secureStorage.delete(key: AppConstants.userProfileKey);
      LoggerService.info('Auth data cleared successfully');
    } catch (e) {
      LoggerService.error('Failed to clear auth data', e);
      throw SecureStorageException('Failed to clear authentication data');
    }
  }

  // Store a secure value
  static Future<void> storeSecure(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
      LoggerService.debug('Secure value stored for key: $key');
    } catch (e) {
      LoggerService.error('Failed to store secure value for key: $key', e);
      throw SecureStorageException('Failed to store secure value');
    }
  }

  // Retrieve a secure value
  static Future<String?> getSecure(String key) async {
    try {
      final value = await _secureStorage.read(key: key);
      LoggerService.debug(
        'Secure value retrieved for key: $key - ${value != null ? 'Found' : 'Not found'}',
      );
      return value;
    } catch (e) {
      LoggerService.error('Failed to retrieve secure value for key: $key', e);
      return null;
    }
  }

  // Delete a secure value
  static Future<void> deleteSecure(String key) async {
    try {
      await _secureStorage.delete(key: key);
      LoggerService.debug('Secure value deleted for key: $key');
    } catch (e) {
      LoggerService.error('Failed to delete secure value for key: $key', e);
      throw SecureStorageException('Failed to delete secure value');
    }
  }

  // Store a preference value
  static Future<void> storePreference(String key, dynamic value) async {
    try {
      if (_prefs == null) await init();

      if (value is String) {
        await _prefs!.setString(key, value);
      } else if (value is int) {
        await _prefs!.setInt(key, value);
      } else if (value is double) {
        await _prefs!.setDouble(key, value);
      } else if (value is bool) {
        await _prefs!.setBool(key, value);
      } else if (value is List<String>) {
        await _prefs!.setStringList(key, value);
      } else {
        await _prefs!.setString(key, jsonEncode(value));
      }

      LoggerService.debug('Preference stored for key: $key');
    } catch (e) {
      LoggerService.error('Failed to store preference for key: $key', e);
      throw StorageException('Failed to store preference');
    }
  }

  // Retrieve a preference value
  static Future<T?> getPreference<T>(String key) async {
    try {
      if (_prefs == null) await init();

      final value = _prefs!.get(key);
      LoggerService.debug(
        'Preference retrieved for key: $key - ${value != null ? 'Found' : 'Not found'}',
      );
      return value as T?;
    } catch (e) {
      LoggerService.error('Failed to retrieve preference for key: $key', e);
      return null;
    }
  }

  // Delete a preference value
  static Future<void> deletePreference(String key) async {
    try {
      if (_prefs == null) await init();
      await _prefs!.remove(key);
      LoggerService.debug('Preference deleted for key: $key');
    } catch (e) {
      LoggerService.error('Failed to delete preference for key: $key', e);
      throw StorageException('Failed to delete preference');
    }
  }

  // Clear all data
  static Future<void> clearAll() async {
    try {
      await _secureStorage.deleteAll();
      if (_prefs == null) await init();
      await _prefs!.clear();
      LoggerService.info('All storage data cleared successfully');
    } catch (e) {
      LoggerService.error('Failed to clear all storage data', e);
      throw StorageException('Failed to clear all data');
    }
  }

  // Check if first launch
  static Future<bool> isFirstLaunch() async {
    final isFirst =
        await getPreference<bool>(AppConstants.isFirstLaunchKey) ?? true;
    if (isFirst) {
      await storePreference(AppConstants.isFirstLaunchKey, false);
    }
    return isFirst;
  }
}
