import '../entities/user.dart';

abstract class AuthRepository {
  // Login with mobile/email and password
  Future<User> login(String login, String password);
  
  // Logout current user
  Future<void> logout();
  
  // Get current user profile
  Future<User> getProfile();
  
  // Refresh user profile
  Future<User> refreshProfile();
  
  // Check if user is authenticated
  Future<bool> isAuthenticated();
  
  // Get cached user data
  Future<User?> getCachedUser();
  
  // Clear authentication data
  Future<void> clearAuthData();
}
