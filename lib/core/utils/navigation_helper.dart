import 'package:flutter/material.dart';

/// Navigation helper for easy navigation throughout the app
class NavigationHelper {
  // Global navigator key
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Get current context
  static BuildContext? get context => navigatorKey.currentContext;

  /// Get current navigator state
  static NavigatorState? get navigator => navigatorKey.currentState;

  /// Push a new route
  static Future<T?> push<T>(String routeName, {Object? arguments}) {
    return navigator!.pushNamed<T>(routeName, arguments: arguments);
  }

  /// Push and replace current route
  static Future<T?> pushReplacement<T, TO>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) {
    return navigator!.pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  /// Push and remove all previous routes
  static Future<T?> pushAndRemoveUntil<T>(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) {
    return navigator!.pushNamedAndRemoveUntil<T>(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  /// Pop current route
  static void pop<T>([T? result]) {
    if (navigator!.canPop()) {
      navigator!.pop<T>(result);
    }
  }

  /// Pop until a specific route
  static void popUntil(String routeName) {
    navigator!.popUntil(ModalRoute.withName(routeName));
  }

  /// Pop until root
  static void popToRoot() {
    navigator!.popUntil((route) => route.isFirst);
  }

  /// Check if can pop
  static bool canPop() {
    return navigator!.canPop();
  }

  /// Push with material page route
  static Future<T?> pushPage<T>(Widget page) {
    return navigator!.push<T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Push replacement with material page route
  static Future<T?> pushReplacementPage<T, TO>(Widget page, {TO? result}) {
    return navigator!.pushReplacement<T, TO>(
      MaterialPageRoute(builder: (_) => page),
      result: result,
    );
  }

  /// Show dialog
  static Future<T?> showDialogWidget<T>(Widget dialog) {
    return showDialog<T>(
      context: context!,
      builder: (_) => dialog,
    );
  }

  /// Show bottom sheet
  static Future<T?> showBottomSheetWidget<T>(Widget sheet) {
    return showModalBottomSheet<T>(
      context: context!,
      builder: (_) => sheet,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }

  /// Show snackbar
  static void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }

  /// Show error snackbar
  static void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  /// Show success snackbar
  static void showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

