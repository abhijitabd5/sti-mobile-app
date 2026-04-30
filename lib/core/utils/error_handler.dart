import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class ErrorHandler {
  static final Logger _logger = Logger();
  
  // Handle Dio exceptions and return user-friendly messages
  static String handleError(dynamic error) {
    _logger.e('Error occurred: $error');
    
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is FormatException) {
      return 'Invalid data format received';
    } else if (error is TypeError) {
      return 'Data processing error occurred';
    } else {
      return 'An unexpected error occurred. Please try again.';
    }
  }
  
  // Handle specific Dio errors
  static String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet connection.';
      
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      
      case DioExceptionType.receiveTimeout:
        return 'Server response timeout. Please try again.';
      
      case DioExceptionType.badResponse:
        return _handleHttpError(error);
      
      case DioExceptionType.cancel:
        return 'Request was cancelled';
      
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      
      case DioExceptionType.badCertificate:
        return 'Security certificate error. Please contact support.';
      
      case DioExceptionType.unknown:
      default:
        return 'Network error occurred. Please try again.';
    }
  }
  
  // Handle HTTP status code errors
  static String _handleHttpError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    
    // Try to extract error message from response
    String? serverMessage;
    if (data is Map<String, dynamic>) {
      serverMessage = data['message'] ?? 
                     data['error'] ?? 
                     data['detail'] ??
                     data['msg'];
    }
    
    switch (statusCode) {
      case 400:
        return serverMessage ?? 'Invalid request. Please check your input.';
      
      case 401:
        return 'Session expired. Please login again.';
      
      case 403:
        return 'Access denied. You don\'t have permission to perform this action.';
      
      case 404:
        return 'Requested resource not found.';
      
      case 409:
        return serverMessage ?? 'Conflict occurred. Data may already exist.';
      
      case 422:
        return serverMessage ?? 'Invalid data provided. Please check your input.';
      
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      
      case 500:
        return 'Server error occurred. Please try again later.';
      
      case 502:
        return 'Service temporarily unavailable. Please try again later.';
      
      case 503:
        return 'Service maintenance in progress. Please try again later.';
      
      default:
        return serverMessage ?? 'Server error occurred. Please try again.';
    }
  }
  
  // Extract validation errors from server response
  static Map<String, String> extractValidationErrors(DioException error) {
    final Map<String, String> errors = {};
    
    if (error.response?.statusCode == 422) {
      final data = error.response?.data;
      
      if (data is Map<String, dynamic>) {
        // Laravel validation errors format
        if (data.containsKey('errors')) {
          final validationErrors = data['errors'] as Map<String, dynamic>?;
          validationErrors?.forEach((field, messages) {
            if (messages is List && messages.isNotEmpty) {
              errors[field] = messages.first.toString();
            }
          });
        }
        
        // Simple field-message format
        else {
          data.forEach((key, value) {
            if (value is String) {
              errors[key] = value;
            } else if (value is List && value.isNotEmpty) {
              errors[key] = value.first.toString();
            }
          });
        }
      }
    }
    
    return errors;
  }
  
  // Check if error is network related
  static bool isNetworkError(dynamic error) {
    if (error is DioException) {
      return error.type == DioExceptionType.connectionError ||
             error.type == DioExceptionType.connectionTimeout ||
             error.type == DioExceptionType.receiveTimeout ||
             error.type == DioExceptionType.sendTimeout;
    }
    return false;
  }
  
  // Check if error is authentication related
  static bool isAuthError(dynamic error) {
    if (error is DioException) {
      return error.response?.statusCode == 401;
    }
    return false;
  }
  
  // Check if error is server related
  static bool isServerError(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      return statusCode != null && statusCode >= 500;
    }
    return false;
  }
}