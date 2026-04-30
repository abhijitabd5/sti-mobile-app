import 'package:dio/dio.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../services/dio_client.dart';
import '../../../../services/logger_service.dart';
import '../models/login_response_dto.dart';
import '../models/user_dto.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseDto> login(String login, String password);
  Future<void> logout();
  Future<UserDto> getProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio = DioClient.instance;
  
  @override
  Future<LoginResponseDto> login(String login, String password) async {
    try {
      LoggerService.info('AuthRemoteDataSource: Attempting login');
      
      final response = await _dio.post(
        ApiEndpoints.login,
        data: {
          'login': login,
          'password': password,
        },
      );
      
      LoggerService.info('AuthRemoteDataSource: Login response received');
      
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return LoginResponseDto.fromJson(data);
      } else {
        throw FormatException('Invalid response format');
      }
    } on DioException catch (e) {
      LoggerService.error('AuthRemoteDataSource: Login failed', e);
      rethrow;
    } catch (e) {
      LoggerService.error('AuthRemoteDataSource: Unexpected login error', e);
      rethrow;
    }
  }
  
  @override
  Future<void> logout() async {
    try {
      LoggerService.info('AuthRemoteDataSource: Attempting logout');
      
      await _dio.post(ApiEndpoints.logout);
      
      LoggerService.info('AuthRemoteDataSource: Logout successful');
    } on DioException catch (e) {
      LoggerService.error('AuthRemoteDataSource: Logout failed', e);
      rethrow;
    } catch (e) {
      LoggerService.error('AuthRemoteDataSource: Unexpected logout error', e);
      rethrow;
    }
  }
  
  @override
  Future<UserDto> getProfile() async {
    try {
      LoggerService.info('AuthRemoteDataSource: Fetching user profile');
      
      final response = await _dio.get(ApiEndpoints.profile);
      
      LoggerService.info('AuthRemoteDataSource: Profile response received');
      
      // Handle different response formats
      final data = response.data;
      if (data is Map<String, dynamic>) {
        if (data['data'] is Map<String, dynamic>) {
          final dataMap = data['data'] as Map<String, dynamic>;
          final userData = dataMap['user'] is Map<String, dynamic>
              ? dataMap['user'] as Map<String, dynamic>
              : dataMap;
          return UserDto.fromJson(userData);
        } else {
          return UserDto.fromJson(data);
        }
      } else {
        throw FormatException('Invalid response format');
      }
    } on DioException catch (e) {
      LoggerService.error('AuthRemoteDataSource: Get profile failed', e);
      rethrow;
    } catch (e) {
      LoggerService.error('AuthRemoteDataSource: Unexpected get profile error', e);
      rethrow;
    }
  }
}
