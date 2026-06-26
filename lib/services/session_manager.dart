import '../features/auth/domain/entities/user.dart';
import 'logger_service.dart';

class SessionManager {
  static User? _currentUser;
  static bool _isInitialized = false;

  // Get current user in-memory (synchronously)
  static User? get currentUser => _currentUser;

  // Check if user is authenticated in-memory (synchronously)
  static bool get isAuthenticated => _currentUser != null;

  // Check if session is initialized in-memory (synchronously)
  static bool get isInitialized => _isInitialized;

  // Update in-memory session
  static void setSession(User? user) {
    _currentUser = user;
    _isInitialized = true;
    LoggerService.info(
      'SessionManager: Session updated (user: ${user?.displayName})',
    );
  }

  // Clear in-memory session
  static void clearSession() {
    _currentUser = null;
    _isInitialized = true;
    LoggerService.info('SessionManager: Session cleared');
  }
}
