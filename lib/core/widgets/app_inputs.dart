import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppDropdown
/// ─────────────────────────────────────────────────────────────────────────────
/// A styled dropdown selector consistent with AppTextField.

class AppDropdown<T> extends StatelessWidget {
  final String? label;
  final String hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final bool required;
  final Widget? prefixIcon;

  const AppDropdown({
    super.key,
    this.label,
    required this.hint,
    required this.value,
    required this.items,
    this.onChanged,
    this.validator,
    this.required = false,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            children: [
              Text(
                label!,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),
              if (required)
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
        DropdownButtonFormField<T>(
          value: value,
          isExpanded: true,
          items: items,
          onChanged: onChanged,
          validator: validator,
          style: AppTextStyles.infoValue.copyWith(
            color: AppColors.textPrimary(context),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textLabel(context),
            size: 20,
          ),
          decoration: _decoration(context),
          dropdownColor: AppColors.surface(context),
          borderRadius: BorderRadius.circular(12),
        ),
      ],
    );
  }

  InputDecoration _decoration(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.label.copyWith(
        color: AppColors.textMuted(context),
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: prefixIcon != null
          ? Padding(padding: const EdgeInsets.all(12), child: prefixIcon)
          : null,
      filled: true,
      fillColor: AppColors.background(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
      ),
      errorStyle: AppTextStyles.warningCritical.copyWith(height: 1.4),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// AppDatePickerField
/// ─────────────────────────────────────────────────────────────────────────────
/// A specialized input field that triggers a premium date picker.

class AppDatePickerField extends StatelessWidget {
  final String? label;
  final String hint;
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool required;
  final String? Function(String?)? validator;

  const AppDatePickerField({
    super.key,
    this.label,
    required this.hint,
    required this.selectedDate,
    required this.onDateSelected,
    this.firstDate,
    this.lastDate,
    this.required = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(
      text: selectedDate != null
          ? DateFormat('dd MMM yyyy').format(selectedDate!)
          : '',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            children: [
              Text(
                label!,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textLabel(context),
                ),
              ),
              if (required)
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
          controller: controller,
          readOnly: true,
          onTap: () => _selectDate(context),
          validator: validator,
          style: AppTextStyles.infoValue.copyWith(
            color: AppColors.textPrimary(context),
          ),
          decoration: _decoration(context),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary(context),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      onDateSelected(picked);
    }
  }

  InputDecoration _decoration(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.label.copyWith(
        color: AppColors.textMuted(context),
        fontWeight: FontWeight.w400,
      ),
      suffixIcon: Icon(
        Icons.calendar_today_rounded,
        size: 18,
        color: AppColors.textLabel(context),
      ),
      filled: true,
      fillColor: AppColors.background(context),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.border(context)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
      ),
      errorStyle: AppTextStyles.warningCritical.copyWith(height: 1.4),
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// AppFilePicker
/// ─────────────────────────────────────────────────────────────────────────────

class AppFilePicker extends StatelessWidget {
  final String label;
  final String? fileName;
  final VoidCallback onPick;
  final VoidCallback onRemove;
  final bool isLoading;

  const AppFilePicker({
    super.key,
    required this.label,
    this.fileName,
    required this.onPick,
    required this.onRemove,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.metadata.copyWith(
            color: AppColors.textLabel(context),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.background(context),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: fileName != null
                  ? AppColors.primary
                  : AppColors.border(context),
              width: fileName != null ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                fileName != null
                    ? Icons.description_rounded
                    : Icons.cloud_upload_outlined,
                color: fileName != null
                    ? AppColors.primary
                    : AppColors.textMuted(context),
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  fileName ?? 'Select File (JPG, PNG, PDF)',
                  style: AppTextStyles.metadata.copyWith(
                    color: fileName != null
                        ? AppColors.textPrimary(context)
                        : AppColors.textMuted(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (fileName != null)
                GestureDetector(
                  onTap: onRemove,
                  child: const Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: Color(0xFFDC2626),
                  ),
                )
              else
                TextButton(
                  onPressed: isLoading ? null : onPick,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(60, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Browse',
                    style: AppTextStyles.metadata.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
