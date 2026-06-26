import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../core/constants/app_constants.dart';
import '../core/exceptions/app_exceptions.dart';
import 'secure_storage.dart';
import 'logger_service.dart';

class DioClient {
  static late Dio _dio;
  static final Connectivity _connectivity = Connectivity();

  // Initialize Dio client
  static void init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiUrl,
        connectTimeout: const Duration(
          milliseconds: AppConstants.connectionTimeout,
        ),
        receiveTimeout: const Duration(
          milliseconds: AppConstants.receiveTimeout,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_AuthInterceptor());
    _dio.interceptors.add(_LoggingInterceptor());
    _dio.interceptors.add(_ErrorInterceptor());

    LoggerService.info('DioClient initialized successfully');
  }

  // Get Dio instance
  static Dio get instance => _dio;

  // Check internet connectivity
  static Future<bool> hasInternetConnection() async {
    try {
      final connectivityResults = await _connectivity.checkConnectivity();
      return !connectivityResults.contains(ConnectivityResult.none);
    } catch (e) {
      LoggerService.error('Failed to check connectivity', e);
      return false;
    }
  }
}

// Authentication Interceptor
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth for login endpoint
    if (options.path.contains('/auth/login')) {
      return handler.next(options);
    }

    // Add auth token to headers
    final token = await SecureStorage.getAuthToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}

// Logging Interceptor
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    LoggerService.logRequest(
      options.method,
      '${options.baseUrl}${options.path}',
      options.data,
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    LoggerService.logResponse(
      response.requestOptions.method,
      '${response.requestOptions.baseUrl}${response.requestOptions.path}',
      response.statusCode ?? 0,
      response.data,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    LoggerService.error(
      'API Error: ${err.requestOptions.method} ${err.requestOptions.path}',
      err,
    );
    handler.next(err);
  }
}

// Error Interceptor
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized - clear auth data and redirect to login
    if (err.response?.statusCode == 401) {
      LoggerService.warning('Unauthorized access - clearing auth data');
      await SecureStorage.clearAuthData();
      // Note: Navigation to login screen should be handled by the auth provider
    }

    // Check internet connectivity for network errors
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout) {
      final hasConnection = await DioClient.hasInternetConnection();
      if (!hasConnection) {
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            type: DioExceptionType.connectionError,
            error: const NoInternetException(),
          ),
        );
        return;
      }
    }

    handler.next(err);
  }
}

// API Response wrapper
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final Map<String, dynamic>? meta;

  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.meta,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? true,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'],
      message: json['message'],
      meta: json['meta'],
    );
  }
}

// Paginated response wrapper
class PaginatedResponse<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;
  final bool hasNextPage;
  final bool hasPreviousPage;

  const PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final dataList = (json['data'] as List<dynamic>)
        .map((item) => fromJsonT(item as Map<String, dynamic>))
        .toList();

    final meta = json['meta'] ?? json['pagination'] ?? json;
    final currentPage = meta['current_page'] ?? meta['page'] ?? 1;
    final lastPage = meta['last_page'] ?? meta['totalPages'] ?? 1;

    return PaginatedResponse<T>(
      data: dataList,
      currentPage: currentPage is int
          ? currentPage
          : int.tryParse(currentPage.toString()) ?? 1,
      lastPage: lastPage is int
          ? lastPage
          : int.tryParse(lastPage.toString()) ?? 1,
      perPage: meta['per_page'] ?? meta['limit'] ?? dataList.length,
      total: meta['total'] ?? dataList.length,
      hasNextPage: meta['hasNext'] ?? (currentPage < lastPage),
      hasPreviousPage: meta['hasPrev'] ?? (currentPage > 1),
    );
  }
}
