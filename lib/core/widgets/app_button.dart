import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

enum AppButtonType {
  primary,
  secondary,
  outline,
  text,
}

enum AppButtonSize {
  small,
  medium,
  large,
}

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  
  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });
  
  // Primary button constructor
  const AppButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
  }) : type = AppButtonType.primary,
       backgroundColor = null,
       textColor = null,
       borderColor = null;
  
  // Secondary button constructor
  const AppButton.secondary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
  }) : type = AppButtonType.secondary,
       backgroundColor = null,
       textColor = null,
       borderColor = null;
  
  // Outline button constructor
  const AppButton.outline({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
  }) : type = AppButtonType.outline,
       backgroundColor = null,
       textColor = null,
       borderColor = null;
  
  // Text button constructor
  const AppButton.text({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
  }) : type = AppButtonType.text,
       backgroundColor = null,
       textColor = null,
       borderColor = null;
  
  @override
  Widget build(BuildContext context) {
    // Get button dimensions based on size
    final (height, horizontalPadding, fontSize) = _getButtonDimensions();
    
    // Build button content
    Widget buttonContent = _buildButtonContent(context, fontSize);
    
    // Wrap with SizedBox if full width
    if (isFullWidth) {
      buttonContent = SizedBox(
        width: double.infinity,
        height: height,
        child: Center(child: buttonContent),
      );
    }
    
    final borderRadius = BorderRadius.circular(12);

    switch (type) {
      case AppButtonType.primary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? Colors.white,
            disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
            disabledForegroundColor: Colors.white70,
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
          ),
          child: buttonContent,
        );
      
      case AppButtonType.secondary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.surface(context),
            foregroundColor: textColor ?? AppColors.textPrimary(context),
            disabledBackgroundColor: AppColors.surface(context).withOpacity(0.5),
            disabledForegroundColor: AppColors.textMuted(context),
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius,
              side: BorderSide(color: AppColors.border(context)),
            ),
          ),
          child: buttonContent,
        );
      
      case AppButtonType.outline:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            side: BorderSide(
              color: borderColor ?? AppColors.primary,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
          ),
          child: buttonContent,
        );
      
      case AppButtonType.text:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: buttonContent,
        );
    }
  }
  
  Widget _buildButtonContent(BuildContext context, double fontSize) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: type == AppButtonType.primary ? Colors.white : AppColors.primary,
        ),
      );
    }
    
    final style = AppTextStyles.subheading.copyWith(
      fontSize: fontSize,
      color: _getTextColor(context),
    );

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: 8),
          Text(text, style: style),
        ],
      );
    }
    
    return Text(text, style: style);
  }

  Color _getTextColor(BuildContext context) {
    if (textColor != null) return textColor!;
    switch (type) {
      case AppButtonType.primary:
        return Colors.white;
      case AppButtonType.secondary:
        return AppColors.textPrimary(context);
      case AppButtonType.outline:
      case AppButtonType.text:
        return AppColors.primary;
    }
  }
  
  (double, double, double) _getButtonDimensions() {
    switch (size) {
      case AppButtonSize.small:
        return (36.0, 16.0, 13.0);
      case AppButtonSize.medium:
        return (48.0, 24.0, 15.0);
      case AppButtonSize.large:
        return (56.0, 32.0, 16.0);
    }
  }
}