import 'package:dio/dio.dart';
import '../core/constants/api_endpoints.dart';
import '../core/exceptions/app_exceptions.dart';
import '../features/auth/data/models/user_dto.dart';
import '../features/auth/domain/entities/user.dart';
import 'dio_client.dart';
import 'secure_storage.dart';
import 'logger_service.dart';

class SessionManager {
  static User? _currentUser;
  static bool _isInitialized = false;
  
  // Get current user
  static User? get currentUser => _currentUser;
  
  // Check if user is authenticated
  static bool get isAuthenticated => _currentUser != null;
  
  // Check if session is initialized
  static bool get isInitialized => _isInitialized;
  
  // Initialize session on app launch
  static Future<bool> initializeSession() async {
    try {
      LoggerService.info('Initializing session...');
      
      // Check if auth token exists
      final token = await SecureStorage.getAuthToken();
      if (token == null) {
        LoggerService.info('No auth token found - user not authenticated');
        _isInitialized = true;
        return false;
      }
      
      // Validate token with backend and get user profile
      final isValid = await _validateTokenAndLoadProfile();
      _isInitialized = true;
      
      if (isValid) {
        LoggerService.info('Session initialized successfully - user authenticated');
        return true;
      } else {
        LoggerService.warning('Token validation failed - clearing auth data');
        await clearSession();
        return false;
      }
    } catch (e) {
      LoggerService.error('Failed to initialize session', e);
      _isInitialized = true;
      await clearSession();
      return false;
    }
  }
  
  // Login user
  static Future<User> login(String login, String password) async {
    try {
      LoggerService.info('Attempting login for: $login');
      
      final response = await DioClient.instance.post(
        ApiEndpoints.login,
        data: {
          'login': login,
          'password': password,
        },
      );
      
      final root = _asMap(response.data);
      if (root == null) {
        throw const ServerException('Invalid response from server');
      }

      final payload = _extractDataMap(root);
      
      // Extract token and user data
      final tokensData = payload['tokens'] is Map<String, dynamic>
          ? payload['tokens'] as Map<String, dynamic>
          : null;
      final token = (tokensData?['access_token'] ?? root['token'] ?? root['access_token']) as String?;
      final refreshToken = tokensData?['refresh_token'] as String?;
      final userData = _asMap(payload['user']) ?? _asMap(root['user']) ?? _asMap(root['data']);
      
      if (token == null || userData == null) {
        throw const ServerException('Invalid login response format');
      }
      
      // Store token securely
      await SecureStorage.storeAuthToken(token);
      if ((refreshToken ?? '').isNotEmpty) {
        await SecureStorage.storeRefreshToken(refreshToken!);
      }
      
      // Create user entity and store profile
      final user = _userFromJson(userData);
      await SecureStorage.storeUserProfile(user.toJson());
      
      // Update current user
      _currentUser = user;
      
      LoggerService.info('Login successful for user: ${user.displayName}');
      return user;
    } on DioException catch (e) {
      LoggerService.error('Login failed', e);
      
      if (e.response?.statusCode == 401) {
        throw const AuthException('Invalid mobile/email or password');
      } else if (e.response?.statusCode == 422) {
        final errors = _extractValidationErrors(e);
        throw ValidationException('Validation failed', errors);
      } else {
        throw ServerException(_getErrorMessage(e));
      }
    } catch (e) {
      LoggerService.error('Unexpected login error', e);
      throw ServerException('Login failed: ${e.toString()}');
    }
  }
  
  // Logout user
  static Future<void> logout() async {
    try {
      LoggerService.info('Logging out user');
      
      // Call logout endpoint (optional - don't fail if it doesn't work)
      try {
        await DioClient.instance.post(ApiEndpoints.logout);
      } catch (e) {
        LoggerService.warning('Logout endpoint call failed', e);
      }
      
      // Clear session data
      await clearSession();
      
      LoggerService.info('Logout completed successfully');
    } catch (e) {
      LoggerService.error('Logout failed', e);
      // Still clear local session even if server call fails
      await clearSession();
    }
  }
  
  // Refresh user profile
  static Future<User> refreshProfile() async {
    try {
      LoggerService.info('Refreshing user profile');
      
      final response = await DioClient.instance.get(ApiEndpoints.profile);
      final root = _asMap(response.data);
      final data = root == null ? null : _extractDataMap(root);
      final userData = _asMap(data?['user']) ?? _asMap(data) ?? root;
      
      if (userData == null) {
        throw const ServerException('Invalid profile response');
      }
      
      // Update current user and stored profile
      final user = _userFromJson(userData);
      _currentUser = user;
      await SecureStorage.storeUserProfile(user.toJson());
      
      LoggerService.info('Profile refreshed successfully');
      return user;
    } on DioException catch (e) {
      LoggerService.error('Profile refresh failed', e);
      
      if (e.response?.statusCode == 401) {
        await clearSession();
        throw const UnauthorizedException();
      } else {
        throw ServerException(_getErrorMessage(e));
      }
    } catch (e) {
      LoggerService.error('Unexpected profile refresh error', e);
      throw ServerException('Profile refresh failed: ${e.toString()}');
    }
  }
  
  // Clear session data
  static Future<void> clearSession() async {
    try {
      await SecureStorage.clearAuthData();
      _currentUser = null;
      LoggerService.info('Session cleared successfully');
    } catch (e) {
      LoggerService.error('Failed to clear session', e);
      _currentUser = null; // Clear in-memory data anyway
    }
  }
  
  // Validate token and load profile from storage
  static Future<bool> _validateTokenAndLoadProfile() async {
    try {
      // First try to load profile from storage
      final profileData = await SecureStorage.getUserProfile();
      if (profileData != null) {
        _currentUser = User.fromJson(profileData);
      }
      
      // Validate token with server
      final response = await DioClient.instance.get(ApiEndpoints.profile);
      final root = _asMap(response.data);
      final data = root == null ? null : _extractDataMap(root);
      final userData = _asMap(data?['user']) ?? _asMap(data) ?? root;
      
      if (userData != null) {
        // Update stored profile if server data is different
        final user = _userFromJson(userData);
        await SecureStorage.storeUserProfile(user.toJson());
        _currentUser = user;
        return true;
      }
      
      return false;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return false; // Token is invalid
      }
      
      // For other errors, if we have cached profile, consider it valid
      // This allows offline functionality
      return _currentUser != null;
    } catch (e) {
      // For unexpected errors, if we have cached profile, consider it valid
      return _currentUser != null;
    }
  }
  
  // Extract validation errors from Dio exception
  static Map<String, String> _extractValidationErrors(DioException error) {
    final Map<String, String> errors = {};
    
    try {
      final data = error.response?.data;
      if (data is Map<String, dynamic> && data.containsKey('errors')) {
        final validationErrors = data['errors'] as Map<String, dynamic>;
        validationErrors.forEach((field, messages) {
          if (messages is List && messages.isNotEmpty) {
            errors[field] = messages.first.toString();
          }
        });
      }
    } catch (e) {
      LoggerService.error('Failed to extract validation errors', e);
    }
    
    return errors;
  }
  
  // Get error message from Dio exception
  static String _getErrorMessage(DioException error) {
    try {
      final data = error.response?.data;
      if (data is Map<String, dynamic>) {
        return data['message'] ?? 
               data['error'] ?? 
               'An error occurred';
      }
    } catch (e) {
      LoggerService.error('Failed to extract error message', e);
    }
    
    return 'An error occurred';
  }

  static Map<String, dynamic>? _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    return null;
  }

  static Map<String, dynamic> _extractDataMap(Map<String, dynamic> root) {
    final nested = _asMap(root['data']);
    return nested ?? root;
  }

  static User _userFromJson(Map<String, dynamic> data) {
    if (data.containsKey('first_name') && data.containsKey('mobile')) {
      return UserDto.fromJson(data).toEntity();
    }
    return User.fromJson(data);
  }
}
