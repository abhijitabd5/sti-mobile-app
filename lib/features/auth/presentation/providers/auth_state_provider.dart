import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../services/logger_service.dart';
import '../../../../services/session_manager.dart';
import '../../domain/entities/user.dart';
import 'auth_providers.dart';

part 'auth_state_provider.g.dart';

// Auth State
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;
  final bool isInitialized;

  const AuthState({
    required this.status,
    this.user,
    this.errorMessage,
    this.isInitialized = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    bool clearUser = false,
    String? errorMessage,
    bool clearErrorMessage = false,
    bool? isInitialized,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
      isInitialized: isInitialized ?? this.isInitialized,
    );
  }

  // Convenience getters
  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.error && errorMessage != null;
}

// Auth State Notifier
@riverpod
class AuthStateNotifier extends _$AuthStateNotifier {
  @override
  AuthState build() {
    // Initialize session on first build
    Future.microtask(() => _initializeSession());

    return const AuthState(status: AuthStatus.initial, isInitialized: false);
  }

  // Initialize session
  Future<void> _initializeSession() async {
    // Don't initialize if already authenticated or loading (prevent race conditions)
    if (state.isAuthenticated || state.isLoading) return;

    try {
      LoggerService.info('AuthStateNotifier: Initializing session');

      state = state.copyWith(status: AuthStatus.loading);

      final repo = ref.read(authRepositoryProvider);
      final isAuth = await repo.isAuthenticated();

      // Check again if we haven't been logged in while waiting for session init
      if (state.isAuthenticated) return;

      if (isAuth) {
        final user = await repo.getCachedUser() ?? await repo.getProfile();
        SessionManager.setSession(user);
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          isInitialized: true,
          clearErrorMessage: true,
        );
        LoggerService.info(
          'AuthStateNotifier: Session initialized - user authenticated',
        );
      } else {
        SessionManager.clearSession();
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
          isInitialized: true,
          clearErrorMessage: true,
        );
        LoggerService.info(
          'AuthStateNotifier: Session initialized - user not authenticated',
        );
      }
    } catch (e) {
      LoggerService.error(
        'AuthStateNotifier: Session initialization failed',
        e,
      );
      SessionManager.clearSession();
      state = state.copyWith(
        status: AuthStatus.error,
        user: null,
        isInitialized: true,
        errorMessage: 'Failed to initialize session',
      );
    }
  }

  // Login
  Future<void> login(String login, String password) async {
    try {
      LoggerService.info('AuthStateNotifier: Attempting login');

      state = state.copyWith(
        status: AuthStatus.loading,
        clearErrorMessage: true,
      );

      final repo = ref.read(authRepositoryProvider);
      final user = await repo.login(login, password);
      SessionManager.setSession(user);

      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        isInitialized: true, // Ensure initialized is true after login
        clearErrorMessage: true,
      );

      LoggerService.info('AuthStateNotifier: Login successful');
    } on ValidationException catch (e) {
      LoggerService.error('AuthStateNotifier: Login validation failed', e);
      state = state.copyWith(status: AuthStatus.error, errorMessage: e.message);
      rethrow;
    } on AuthException catch (e) {
      LoggerService.error('AuthStateNotifier: Login auth failed', e);
      state = state.copyWith(status: AuthStatus.error, errorMessage: e.message);
    } catch (e) {
      LoggerService.error('AuthStateNotifier: Login failed', e);
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'Login failed. Please try again.',
      );
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      LoggerService.info('AuthStateNotifier: Attempting logout');

      final repo = ref.read(authRepositoryProvider);
      await repo.logout();
      SessionManager.clearSession();

      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        clearErrorMessage: true,
      );

      LoggerService.info('AuthStateNotifier: Logout successful');
    } catch (e) {
      LoggerService.error('AuthStateNotifier: Logout failed', e);
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        clearErrorMessage: true,
      );
    }
  }

  // Refresh profile
  Future<void> refreshProfile() async {
    try {
      LoggerService.info('AuthStateNotifier: Refreshing profile');

      final repo = ref.read(authRepositoryProvider);
      final user = await repo.refreshProfile();
      SessionManager.setSession(user);

      state = state.copyWith(user: user, clearErrorMessage: true);

      LoggerService.info('AuthStateNotifier: Profile refreshed');
    } on UnauthorizedException {
      LoggerService.warning(
        'AuthStateNotifier: Profile refresh - unauthorized',
      );
      SessionManager.clearSession();

      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        clearErrorMessage: true,
      );
    } catch (e) {
      LoggerService.error('AuthStateNotifier: Profile refresh failed', e);
      state = state.copyWith(errorMessage: 'Failed to refresh profile');
    }
  }

  // Clear error
  void clearError() {
    if (state.hasError) {
      state = state.copyWith(
        status: state.user != null
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated,
        clearErrorMessage: true,
      );
    }
  }
}

// Convenience providers
@riverpod
User? currentUser(CurrentUserRef ref) {
  final authState = ref.watch(authStateNotifierProvider);
  return authState.user;
}

@riverpod
bool isAuthenticated(IsAuthenticatedRef ref) {
  final authState = ref.watch(authStateNotifierProvider);
  return authState.isAuthenticated;
}

@riverpod
bool isAuthLoading(IsAuthLoadingRef ref) {
  final authState = ref.watch(authStateNotifierProvider);
  return authState.isLoading;
}

@riverpod
bool isAuthInitialized(IsAuthInitializedRef ref) {
  final authState = ref.watch(authStateNotifierProvider);
  return authState.isInitialized;
}
