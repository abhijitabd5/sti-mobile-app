import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

enum AppTextFieldType { text, email, password, phone, number, multiline }

class AppTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final String? initialValue;
  final AppTextFieldType type;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool readOnly;
  final bool required;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final bool autofocus;
  final String? autofillHints;
  final Color? fillColor;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.initialValue,
    this.type = AppTextFieldType.text,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.required = false,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.inputFormatters,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.autofillHints,
    this.fillColor,
  });

  // Email field constructor
  const AppTextField.email({
    super.key,
    this.label = 'Email',
    this.hint = 'Enter your email address',
    this.helperText,
    this.errorText,
    this.initialValue,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.required = false,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.autofocus = false,
    this.fillColor,
  }) : type = AppTextFieldType.email,
       maxLines = 1,
       minLines = null,
       maxLength = null,
       inputFormatters = null,
       textCapitalization = TextCapitalization.none,
       autofillHints = AutofillHints.email;

  // Password field constructor
  const AppTextField.password({
    super.key,
    this.label = 'Password',
    this.hint = 'Enter your password',
    this.helperText,
    this.errorText,
    this.initialValue,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.required = false,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.autofocus = false,
    this.fillColor,
  }) : type = AppTextFieldType.password,
       maxLines = 1,
       minLines = null,
       maxLength = null,
       inputFormatters = null,
       textCapitalization = TextCapitalization.none,
       autofillHints = AutofillHints.password;

  // Phone field constructor
  const AppTextField.phone({
    super.key,
    this.label = 'Phone Number',
    this.hint = 'Enter your phone number',
    this.helperText,
    this.errorText,
    this.initialValue,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.required = false,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.autofocus = false,
    this.fillColor,
  }) : type = AppTextFieldType.phone,
       maxLines = 1,
       minLines = null,
       maxLength = null,
       inputFormatters = null,
       textCapitalization = TextCapitalization.none,
       autofillHints = AutofillHints.telephoneNumber;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),
              if (widget.required)
                Text(
                  ' *',
                  style: AppTextStyles.label.copyWith(
                    color: const Color(0xFFDC2626),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
        ],
        TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          onEditingComplete: widget.onEditingComplete,
          onFieldSubmitted: widget.onFieldSubmitted,
          validator: widget.validator,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          autofocus: widget.autofocus,
          obscureText: widget.type == AppTextFieldType.password
              ? _obscureText
              : false,
          keyboardType: _getKeyboardType(),
          textInputAction:
              widget.textInputAction ?? _getDefaultTextInputAction(),
          textCapitalization: widget.textCapitalization,
          maxLines: widget.type == AppTextFieldType.password
              ? 1
              : (widget.maxLines ?? _getDefaultMaxLines()),
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          inputFormatters:
              widget.inputFormatters ?? _getDefaultInputFormatters(),
          autofillHints: widget.autofillHints != null
              ? [widget.autofillHints!]
              : null,
          style: AppTextStyles.infoValue.copyWith(
            color: AppColors.textPrimary(context),
          ),
          decoration: _fieldDecoration(context),
        ),
      ],
    );
  }

  InputDecoration _fieldDecoration(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);
    final borderColor = AppColors.border(context);
    final focusColor = AppColors.primary;
    final errorColor = const Color(0xFFDC2626);

    return InputDecoration(
      hintText: widget.hint,
      hintStyle: AppTextStyles.label.copyWith(
        color: AppColors.textMuted(context),
        fontWeight: FontWeight.w400,
      ),
      helperText: widget.helperText,
      helperStyle: AppTextStyles.metadata.copyWith(
        color: AppColors.textMuted(context),
      ),
      errorText: widget.errorText,
      prefixIcon: widget.prefixIcon != null
          ? Padding(padding: const EdgeInsets.all(12), child: widget.prefixIcon)
          : _getDefaultPrefixIcon(context),
      suffixIcon: _buildSuffixIcon(context),
      filled: true,
      fillColor: widget.fillColor ?? AppColors.background(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      // Default border
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: borderColor),
      ),
      // Enabled (idle)
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: borderColor),
      ),
      // Focused
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: focusColor, width: 1.5),
      ),
      // Error
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: errorColor, width: 1.5),
      ),
      // Error text style
      errorStyle: AppTextStyles.warningCritical.copyWith(height: 1.4),
      counterText: widget.maxLength != null ? null : '',
    );
  }

  Widget? _buildSuffixIcon(BuildContext context) {
    if (widget.type == AppTextFieldType.password) {
      return IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: 20,
          color: AppColors.textLabel(context),
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      );
    }
    return widget.suffixIcon;
  }

  Widget? _getDefaultPrefixIcon(BuildContext context) {
    IconData? iconData;
    switch (widget.type) {
      case AppTextFieldType.email:
        iconData = Icons.email_outlined;
        break;
      case AppTextFieldType.password:
        iconData = Icons.lock_outline_rounded;
        break;
      case AppTextFieldType.phone:
        iconData = Icons.phone_outlined;
        break;
      case AppTextFieldType.number:
        iconData = Icons.numbers_outlined;
        break;
      default:
        return null;
    }
    return Icon(iconData, size: 20, color: AppColors.textLabel(context));
  }

  TextInputType _getKeyboardType() {
    switch (widget.type) {
      case AppTextFieldType.email:
        return TextInputType.emailAddress;
      case AppTextFieldType.phone:
        return TextInputType.phone;
      case AppTextFieldType.number:
        return TextInputType.number;
      case AppTextFieldType.multiline:
        return TextInputType.multiline;
      default:
        return TextInputType.text;
    }
  }

  TextInputAction _getDefaultTextInputAction() {
    switch (widget.type) {
      case AppTextFieldType.multiline:
        return TextInputAction.newline;
      default:
        return TextInputAction.next;
    }
  }

  int _getDefaultMaxLines() {
    switch (widget.type) {
      case AppTextFieldType.multiline:
        return 4;
      default:
        return 1;
    }
  }

  List<TextInputFormatter>? _getDefaultInputFormatters() {
    switch (widget.type) {
      case AppTextFieldType.phone:
        return [FilteringTextInputFormatter.digitsOnly];
      case AppTextFieldType.number:
        return [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))];
      default:
        return null;
    }
  }
}
