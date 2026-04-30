import 'package:dio/dio.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/utils/error_handler.dart';
import '../../../../services/secure_storage.dart';
import '../../../../services/logger_service.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  
  const AuthRepositoryImpl(this._remoteDataSource);
  
  @override
  Future<User> login(String login, String password) async {
    try {
      LoggerService.info('AuthRepository: Attempting login');
      
      // Call remote data source
      final loginResponse = await _remoteDataSource.login(login, password);
      
      // Validate response
      if (loginResponse.data.tokens.accessToken.isEmpty) {
        throw const ServerException('Invalid token received from server');
      }
      
      // Store token securely
      await SecureStorage.storeAuthToken(loginResponse.data.tokens.accessToken);
      if ((loginResponse.data.tokens.refreshToken ?? '').isNotEmpty) {
        await SecureStorage.storeRefreshToken(loginResponse.data.tokens.refreshToken!);
      }
      
      // Convert DTO to entity
      final user = loginResponse.data.user.toEntity();
      
      // Store user profile
      await SecureStorage.storeUserProfile(loginResponse.data.user.toJson());
      
      LoggerService.info('AuthRepository: Login successful');
      return user;
    } on DioException catch (e) {
      LoggerService.error('AuthRepository: Login failed with Dio error', e);
      
      if (e.response?.statusCode == 401) {
        throw const AuthException('Invalid mobile/email or password');
      } else if (e.response?.statusCode == 422) {
        final errors = ErrorHandler.extractValidationErrors(e);
        throw ValidationException('Validation failed', errors);
      } else {
        throw ServerException(ErrorHandler.handleError(e));
      }
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      
      LoggerService.error('AuthRepository: Unexpected login error', e);
      throw ServerException('Login failed: ${e.toString()}');
    }
  }
  
  @override
  Future<void> logout() async {
    try {
      LoggerService.info('AuthRepository: Attempting logout');
      
      // Call remote logout (optional - don't fail if it doesn't work)
      try {
        await _remoteDataSource.logout();
      } catch (e) {
        LoggerService.warning('AuthRepository: Remote logout failed', e);
      }
      
      // Clear local auth data
      await clearAuthData();
      
      LoggerService.info('AuthRepository: Logout successful');
    } catch (e) {
      LoggerService.error('AuthRepository: Logout error', e);
      // Still clear local data even if remote call fails
      await clearAuthData();
    }
  }
  
  @override
  Future<User> getProfile() async {
    try {
      LoggerService.info('AuthRepository: Fetching profile');
      
      // Call remote data source
      final userDto = await _remoteDataSource.getProfile();
      
      // Convert DTO to entity
      final user = userDto.toEntity();
      
      // Update stored profile
      await SecureStorage.storeUserProfile(userDto.toJson());
      
      LoggerService.info('AuthRepository: Profile fetched successfully');
      return user;
    } on DioException catch (e) {
      LoggerService.error('AuthRepository: Get profile failed', e);
      
      if (e.response?.statusCode == 401) {
        await clearAuthData();
        throw const UnauthorizedException();
      } else {
        throw ServerException(ErrorHandler.handleError(e));
      }
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      
      LoggerService.error('AuthRepository: Unexpected get profile error', e);
      throw ServerException('Failed to get profile: ${e.toString()}');
    }
  }
  
  @override
  Future<User> refreshProfile() async {
    return getProfile(); // Same implementation for now
  }
  
  @override
  Future<bool> isAuthenticated() async {
    try {
      final token = await SecureStorage.getAuthToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      LoggerService.error('AuthRepository: Failed to check authentication', e);
      return false;
    }
  }
  
  @override
  Future<User?> getCachedUser() async {
    try {
      final profileData = await SecureStorage.getUserProfile();
      if (profileData != null) {
        final userDto = UserDto.fromJson(profileData);
        return userDto.toEntity();
      }
      return null;
    } catch (e) {
      LoggerService.error('AuthRepository: Failed to get cached user', e);
      return null;
    }
  }
  
  @override
  Future<void> clearAuthData() async {
    try {
      await SecureStorage.clearAuthData();
      LoggerService.info('AuthRepository: Auth data cleared');
    } catch (e) {
      LoggerService.error('AuthRepository: Failed to clear auth data', e);
      throw StorageException('Failed to clear authentication data');
    }
  }
}
