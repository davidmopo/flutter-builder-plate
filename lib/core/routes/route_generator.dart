import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/auth/forgot_password_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/ai_chat/ai_chat_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/profile_settings_screen.dart';
import '../../features/settings/notification_settings_screen.dart';
import '../../features/widget_showcase/widget_showcase_screen.dart';

/// Route generator for the app
class RouteGenerator {
  /// Generate route based on route settings
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Get arguments passed to the route
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.root:
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen(), settings);

      case AppRoutes.onboarding:
        return _buildRoute(const OnboardingScreen(), settings);

      case AppRoutes.login:
        return _buildRoute(const LoginScreen(), settings);

      case AppRoutes.register:
        return _buildRoute(const RegisterScreen(), settings);

      case AppRoutes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);

      case AppRoutes.home:
        return _buildRoute(const HomeScreen(), settings);

      case AppRoutes.aiChat:
        return _buildRoute(const AIChatScreen(), settings);

      case AppRoutes.notifications:
        return _buildRoute(const NotificationsScreen(), settings);

      case AppRoutes.settings:
        return _buildRoute(const SettingsScreen(), settings);

      case AppRoutes.profileSettings:
        return _buildRoute(const ProfileSettingsScreen(), settings);

      case AppRoutes.notificationSettings:
        return _buildRoute(const NotificationSettingsScreen(), settings);

      case AppRoutes.widgetShowcase:
        return _buildRoute(const WidgetShowcaseScreen(), settings);

      default:
        return _buildRoute(_ErrorScreen(routeName: settings.name), settings);
    }
  }

  /// Build material page route with custom transition
  static MaterialPageRoute _buildRoute(Widget screen, RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => screen,
      settings: settings,
    );
  }

  /// Build route with custom transition
  static PageRouteBuilder _buildRouteWithTransition(
    Widget screen,
    RouteSettings settings, {
    RouteTransition transition = RouteTransition.fade,
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        switch (transition) {
          case RouteTransition.fade:
            return FadeTransition(opacity: animation, child: child);

          case RouteTransition.slide:
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOut;
            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );

          case RouteTransition.scale:
            return ScaleTransition(
              scale: animation,
              child: child,
            );

          case RouteTransition.none:
            return child;
        }
      },
    );
  }
}

/// Route transition types
enum RouteTransition {
  fade,
  slide,
  scale,
  none,
}

/// Error screen for undefined routes
class _ErrorScreen extends StatelessWidget {
  final String? routeName;

  const _ErrorScreen({this.routeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 80,
              color: Colors.red,
            ),
            const SizedBox(height: 24),
            const Text(
              'Route Not Found',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Route: ${routeName ?? "Unknown"}',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}

