import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppCard
/// ─────────────────────────────────────────────────────────────────────────────
/// A premium container for grouping related content.
/// Used for dashboard stats, form sections, and list items.

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final bool showBorder;
  final double borderRadius;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.backgroundColor,
    this.showBorder = true,
    this.borderRadius = 20,
    this.boxShadow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(20),
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface(context),
        borderRadius: BorderRadius.circular(borderRadius),
        border: showBorder 
            ? Border.all(color: AppColors.border(context), width: 1)
            : null,
        boxShadow: boxShadow,
      ),
      child: child,
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: content,
        ),
      );
    }

    return content;
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// AppSectionHeader
/// ─────────────────────────────────────────────────────────────────────────────
/// Used to mark sections in long forms or detail pages.
/// Example: "Section 1: Student Information"

class AppSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 20,
                color: iconColor ?? AppColors.primary,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              title,
              style: AppTextStyles.subheading.copyWith(
                color: AppColors.textPrimary(context),
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: AppTextStyles.metadata.copyWith(
              color: AppColors.textLabel(context),
            ),
          ),
        ],
      ],
    );
  }
}
