/// App route names
class AppRoutes {
  // Prevent instantiation
  AppRoutes._();

  // Root
  static const String root = '/';

  // Auth routes
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main routes
  static const String home = '/home';
  static const String profile = '/profile';

  // Feature routes
  static const String aiChat = '/ai-chat';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
  static const String profileSettings = '/settings/profile';
  static const String notificationSettings = '/settings/notifications';

  // Showcase
  static const String widgetShowcase = '/widget-showcase';

  // Get all routes as a list
  static List<String> get all => [
        root,
        splash,
        onboarding,
        login,
        register,
        forgotPassword,
        home,
        profile,
        aiChat,
        notifications,
        settings,
        profileSettings,
        notificationSettings,
        widgetShowcase,
      ];
}

