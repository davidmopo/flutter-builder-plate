import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Custom badge widget
class CustomBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const CustomBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.fontSize,
  });

  /// Success badge
  factory CustomBadge.success(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppColors.success,
      textColor: Colors.white,
    );
  }

  /// Error badge
  factory CustomBadge.error(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppColors.error,
      textColor: Colors.white,
    );
  }

  /// Warning badge
  factory CustomBadge.warning(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppColors.warning,
      textColor: Colors.white,
    );
  }

  /// Info badge
  factory CustomBadge.info(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppColors.info,
      textColor: Colors.white,
    );
  }

  /// Primary badge
  factory CustomBadge.primary(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppColors.primary,
      textColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: fontSize ?? 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Notification badge (small circle with count)
class NotificationBadge extends StatelessWidget {
  final int count;
  final Widget child;
  final Color? backgroundColor;
  final Color? textColor;
  final double size;

  const NotificationBadge({
    super.key,
    required this.count,
    required this.child,
    this.backgroundColor,
    this.textColor,
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (count > 0)
          Positioned(
            right: -8,
            top: -8,
            child: Container(
              padding: const EdgeInsets.all(4),
              constraints: BoxConstraints(
                minWidth: size,
                minHeight: size,
              ),
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.error,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  count > 99 ? '99+' : count.toString(),
                  style: TextStyle(
                    color: textColor ?? Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Status badge
class StatusBadge extends StatelessWidget {
  final String status;
  final bool isActive;

  const StatusBadge({
    super.key,
    required this.status,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? AppColors.success : AppColors.textSecondary,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          status,
          style: TextStyle(
            color: isActive ? AppColors.success : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

