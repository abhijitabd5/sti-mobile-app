import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'services/dio_client.dart';
import 'services/logger_service.dart';
import 'services/secure_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize core services
    LoggerService.info('Initializing app services...');
    
    await SecureStorage.init();
    DioClient.init();
    
    LoggerService.info('App services initialized successfully');
    
    runApp(
      const ProviderScope(
        child: ShahabuddinTrainingApp(),
      ),
    );
  } catch (e, stackTrace) {
    LoggerService.fatal('Failed to initialize app', e, stackTrace);
    
    // Show error screen
    runApp(
      MaterialApp(
        title: AppConstants.appName,
        home: AppInitializationErrorScreen(error: e.toString()),
      ),
    );
  }
}

class ShahabuddinTrainingApp extends StatelessWidget {
  const ShahabuddinTrainingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      
      // Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      
      // Navigation Configuration
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.generateRoute,
      
      // Error Handling
      builder: (context, child) {
        // Global error boundary
        ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
          LoggerService.error('Flutter Error', errorDetails.exception, errorDetails.stack);
          return AppErrorWidget(errorDetails: errorDetails);
        };
        
        return child ?? const SizedBox.shrink();
      },
    );
  }
}

// App Initialization Error Screen
class AppInitializationErrorScreen extends StatelessWidget {
  final String error;
  
  const AppInitializationErrorScreen({
    super.key,
    required this.error,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red[400],
              ),
              
              const SizedBox(height: 24),
              
              Text(
                'App Initialization Failed',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                'The app failed to initialize properly. Please restart the app.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 24),
              
              ElevatedButton(
                onPressed: () {
                  // Restart the app
                  main();
                },
                child: const Text('Retry'),
              ),
              
              const SizedBox(height: 16),
              
              // Show error details in debug mode
              if (const bool.fromEnvironment('dart.vm.product') == false) ...[
                ExpansionTile(
                  title: const Text('Error Details'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        error,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Global Error Widget
class AppErrorWidget extends StatelessWidget {
  final FlutterErrorDetails errorDetails;
  
  const AppErrorWidget({
    super.key,
    required this.errorDetails,
  });
  
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        color: Colors.red[50],
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: Colors.red[400],
                ),
                
                const SizedBox(height: 16),
                
                const Text(
                  'Something went wrong',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                const Text(
                  'Please restart the app or contact support if the problem persists.',
                  textAlign: TextAlign.center,
                ),
                
                // Show error details in debug mode
                if (const bool.fromEnvironment('dart.vm.product') == false) ...[
                  const SizedBox(height: 16),
                  Text(
                    errorDetails.exception.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}