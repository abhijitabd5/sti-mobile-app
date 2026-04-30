import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum AppTextFieldType {
  text,
  email,
  password,
  phone,
  number,
  multiline,
}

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
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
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
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (widget.required)
                Text(
                  ' *',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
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
          obscureText: widget.type == AppTextFieldType.password ? _obscureText : false,
          keyboardType: _getKeyboardType(),
          textInputAction: widget.textInputAction ?? _getDefaultTextInputAction(),
          textCapitalization: widget.textCapitalization,
          maxLines: widget.type == AppTextFieldType.password ? 1 : (widget.maxLines ?? _getDefaultMaxLines()),
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          inputFormatters: widget.inputFormatters ?? _getDefaultInputFormatters(),
          autofillHints: widget.autofillHints != null ? [widget.autofillHints!] : null,
          decoration: InputDecoration(
            hintText: widget.hint,
            helperText: widget.helperText,
            errorText: widget.errorText,
            prefixIcon: widget.prefixIcon ?? _getDefaultPrefixIcon(),
            suffixIcon: _buildSuffixIcon(),
            counterText: widget.maxLength != null ? null : '',
          ),
        ),
      ],
    );
  }
  
  Widget? _buildSuffixIcon() {
    if (widget.type == AppTextFieldType.password) {
      return IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility : Icons.visibility_off,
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
  
  Widget? _getDefaultPrefixIcon() {
    switch (widget.type) {
      case AppTextFieldType.email:
        return const Icon(Icons.email_outlined);
      case AppTextFieldType.password:
        return const Icon(Icons.lock_outlined);
      case AppTextFieldType.phone:
        return const Icon(Icons.phone_outlined);
      case AppTextFieldType.number:
        return const Icon(Icons.numbers);
      default:
        return null;
    }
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
        return [
          FilteringTextInputFormatter.digitsOnly,
        ];
      case AppTextFieldType.number:
        return [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
        ];
      default:
        return null;
    }
  }
}