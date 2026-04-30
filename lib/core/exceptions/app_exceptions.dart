// Base exception class
abstract class AppException implements Exception {
  final String message;
  final String? code;
  
  const AppException(this.message, [this.code]);
  
  @override
  String toString() => 'AppException: $message';
}

// Network related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, [super.code]);
}

class ConnectionTimeoutException extends NetworkException {
  const ConnectionTimeoutException() 
      : super('Connection timeout. Please check your internet connection.');
}

class NoInternetException extends NetworkException {
  const NoInternetException() 
      : super('No internet connection. Please check your network.');
}

// Authentication exceptions
class AuthException extends AppException {
  const AuthException(super.message, [super.code]);
}

class UnauthorizedException extends AuthException {
  const UnauthorizedException() 
      : super('Session expired. Please login again.', '401');
}

class ForbiddenException extends AuthException {
  const ForbiddenException() 
      : super('Access denied. You don\'t have permission to perform this action.', '403');
}

// Server exceptions
class ServerException extends AppException {
  const ServerException(super.message, [super.code]);
}

class BadRequestException extends ServerException {
  const BadRequestException(String message) 
      : super(message, '400');
}

class NotFoundException extends ServerException {
  const NotFoundException(String message) 
      : super(message, '404');
}

class ConflictException extends ServerException {
  const ConflictException(String message) 
      : super(message, '409');
}

class ValidationException extends ServerException {
  final Map<String, String> errors;
  
  const ValidationException(String message, this.errors) 
      : super(message, '422');
}

class InternalServerException extends ServerException {
  const InternalServerException() 
      : super('Server error occurred. Please try again later.', '500');
}

// Data exceptions
class DataException extends AppException {
  const DataException(super.message, [super.code]);
}

class ParseException extends DataException {
  const ParseException(String message) 
      : super('Failed to parse data: $message');
}

class CacheException extends DataException {
  const CacheException(String message) 
      : super('Cache error: $message');
}

// Storage exceptions
class StorageException extends AppException {
  const StorageException(super.message, [super.code]);
}

class SecureStorageException extends StorageException {
  const SecureStorageException(String message) 
      : super('Secure storage error: $message');
}

// Business logic exceptions
class BusinessLogicException extends AppException {
  const BusinessLogicException(super.message, [super.code]);
}

class InvalidOperationException extends BusinessLogicException {
  const InvalidOperationException(String message) 
      : super(message);
}