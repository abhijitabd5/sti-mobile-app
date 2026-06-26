import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/providers/auth_state_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/students/presentation/screens/student_list_screen.dart';
import '../../features/students/presentation/screens/enrollment_form_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/loading_overlay.dart';
import '../widgets/app_drawer.dart';

class AppRouter {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String splash = '/';

  // Feature Routes
  static const String students = '/students';
  static const String enrollment = '/students/enroll';
  static const String courses = '/courses';
  static const String enquiries = '/enquiries';
  static const String transactions = '/transactions';
  static const String certificates = '/certificates';
  static const String settingsRoute = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

      case dashboard:
        return MaterialPageRoute(
          builder: (_) => const AuthGuard(child: DashboardScreen()),
          settings: settings,
        );

      case students:
        return MaterialPageRoute(
          builder: (_) => const AuthGuard(child: StudentListScreen()),
          settings: settings,
        );

      case enrollment:
        return MaterialPageRoute(
          builder: (_) => const AuthGuard(child: EnrollmentFormScreen()),
          settings: settings,
        );

      case courses:
      case enquiries:
      case transactions:
      case certificates:
      case settingsRoute:
        return MaterialPageRoute(
          builder: (_) => AuthGuard(
            child: ModulePlaceholderScreen(
              title: _getModuleTitle(settings.name!),
            ),
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const NotFoundScreen(),
          settings: settings,
        );
    }
  }

  static String _getModuleTitle(String route) {
    switch (route) {
      case students:
        return 'Student Management';
      case courses:
        return 'Course Management';
      case enquiries:
        return 'Enquiries & Leads';
      case transactions:
        return 'Financial Transactions';
      case certificates:
        return 'Certificate Management';
      case settingsRoute:
        return 'System Settings';
      default:
        return 'Module';
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Module Placeholder Screen
// ─────────────────────────────────────────────────────────────────────────────

class ModulePlaceholderScreen extends StatelessWidget {
  final String title;
  const ModulePlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(title, style: AppTextStyles.heading.copyWith(fontSize: 18)),
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary(context)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 64,
              color: AppColors.primary.withOpacity(0.5),
            ),
            const SizedBox(height: 24),
            Text(
              'Under Development',
              style: AppTextStyles.subheading.copyWith(
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'We are building the $title module.',
              style: AppTextStyles.description.copyWith(
                color: AppColors.textLabel(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Existing Screens (Splash, AuthGuard, NotFound)
// ─────────────────────────────────────────────────────────────────────────────

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _didNavigate = false;

  @override
  void initState() {
    super.initState();
    _startNavigationTimer();
  }

  void _startNavigationTimer() {
    Future.delayed(const Duration(milliseconds: 1500), () async {
      if (!mounted || _didNavigate) return;

      // Wait for auth initialization if it's still loading
      int attempts = 0;
      while (!ref.read(authStateNotifierProvider).isInitialized &&
          attempts < 10) {
        await Future.delayed(const Duration(milliseconds: 500));
        attempts++;
        if (!mounted) return;
      }

      final authState = ref.read(authStateNotifierProvider);
      _didNavigate = true;

      if (authState.isAuthenticated) {
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      } else {
        Navigator.of(context).pushReplacementNamed(AppRouter.login);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.construction_rounded,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Shahabuddin Training Institute',
              style: AppTextStyles.heading.copyWith(
                color: AppColors.textPrimary(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthGuard extends ConsumerWidget {
  final Widget child;
  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateNotifierProvider);
    if (!authState.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!authState.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (ModalRoute.of(context)?.settings.name != AppRouter.login) {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRouter.login, (route) => false);
        }
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return child;
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: Text(
          'Page Not Found',
          style: AppTextStyles.heading.copyWith(fontSize: 18),
        ),
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: 64,
                color: Color(0xFFDC2626),
              ),
              const SizedBox(height: 24),
              Text(
                '404 - Page Not Found',
                style: AppTextStyles.subheading.copyWith(
                  color: AppColors.textPrimary(context),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'The page you are looking for does not exist or has been moved.',
                style: AppTextStyles.description.copyWith(
                  color: AppColors.textLabel(context),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: 200,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(AppRouter.dashboard),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text('Go to Dashboard'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
