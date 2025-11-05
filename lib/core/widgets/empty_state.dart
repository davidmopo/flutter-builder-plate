import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Empty state widget
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final Color? iconColor;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onActionPressed,
    this.iconColor,
  });

  /// No data empty state
  factory EmptyState.noData({
    String title = 'No Data',
    String? message,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    return EmptyState(
      icon: Icons.inbox,
      title: title,
      message: message ?? 'There is no data to display',
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }

  /// No results empty state
  factory EmptyState.noResults({
    String title = 'No Results',
    String? message,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    return EmptyState(
      icon: Icons.search_off,
      title: title,
      message: message ?? 'No results found for your search',
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
    );
  }

  /// No connection empty state
  factory EmptyState.noConnection({
    String title = 'No Connection',
    String? message,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    return EmptyState(
      icon: Icons.wifi_off,
      title: title,
      message: message ?? 'Please check your internet connection',
      actionLabel: actionLabel ?? 'Retry',
      onActionPressed: onActionPressed,
      iconColor: AppColors.error,
    );
  }

  /// Error empty state
  factory EmptyState.error({
    String title = 'Something Went Wrong',
    String? message,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    return EmptyState(
      icon: Icons.error_outline,
      title: title,
      message: message ?? 'An error occurred. Please try again',
      actionLabel: actionLabel ?? 'Retry',
      onActionPressed: onActionPressed,
      iconColor: AppColors.error,
    );
  }

  /// Coming soon empty state
  factory EmptyState.comingSoon({
    String title = 'Coming Soon',
    String? message,
  }) {
    return EmptyState(
      icon: Icons.upcoming,
      title: title,
      message: message ?? 'This feature is coming soon',
      iconColor: AppColors.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 80,
              color: (iconColor ?? AppColors.textSecondary).withOpacity(0.3),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: 12),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onActionPressed != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onActionPressed,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Error state widget with retry
class ErrorState extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;

  const ErrorState({
    super.key,
    this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState.error(
      message: message,
      onActionPressed: onRetry,
    );
  }
}

/// No internet state widget
class NoInternetState extends StatelessWidget {
  final VoidCallback? onRetry;

  const NoInternetState({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState.noConnection(
      onActionPressed: onRetry,
    );
  }
}

