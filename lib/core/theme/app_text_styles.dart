import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Earth Movers Academy — Semantic Typography System
/// ─────────────────────────────────────────────────────────────────────────────
///
/// USAGE RULE: Always use AppTextStyles.*, never hardcode TextStyle manually.
///
/// Text('Students', style: AppTextStyles.heading)          ✅
/// Text('Students', style: TextStyle(fontSize: 20, ...))   ❌
///
/// ─────────────────────────────────────────────────────────────────────────────

class AppTextStyles {
  AppTextStyles._();

  // ─── COLOR PALETTE (internal) ───────────────────────────────────────────────
  static const Color _slate900 = Color(0xFF0F172A);
  static const Color _slate700 = Color(0xFF334155);
  static const Color _slate500 = Color(0xFF64748B);
  static const Color _slate400 = Color(0xFF94A3B8);
  static const Color _blue600  = Color(0xFF2563EB);
  static const Color _amber700 = Color(0xFFB45309);
  static const Color _red600   = Color(0xFFDC2626);

  // ─────────────────────────────────────────────────────────────────────────────
  // 1. HEADING
  // ─────────────────────────────────────────────────────────────────────────────
  /// Page titles, screen names, major section headers.
  ///
  /// WHERE:
  ///   - AppBar title
  ///   - Top of a screen section ("Student Details", "Issue Certificate")
  ///   - Dialog/bottom sheet titles
  ///
  /// NEVER use for: card content, list items, inline text
  ///
  /// EXAMPLE:
  ///   Text('Students', style: AppTextStyles.heading)
  ///   Text('Certificate Management', style: AppTextStyles.heading)
  static const TextStyle heading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: _slate900,
    letterSpacing: -0.4,
    height: 1.3,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 2. SUBHEADING
  // ─────────────────────────────────────────────────────────────────────────────
  /// Card titles, list item primary names, sub-section labels.
  ///
  /// WHERE:
  ///   - First line of a student card ("John Doe")
  ///   - Course name in a list row ("JCB Excavator Training")
  ///   - Enquiry name, transaction category name
  ///   - Settings section headers
  ///
  /// NEVER use for: AppBar titles (use heading), metadata (use infoValue)
  ///
  /// EXAMPLE:
  ///   Text('John Doe', style: AppTextStyles.subheading)
  ///   Text('JCB Excavator Training', style: AppTextStyles.subheading)
  static const TextStyle subheading = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: _slate900,
    letterSpacing: -0.1,
    height: 1.4,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 3. DESCRIPTION
  // ─────────────────────────────────────────────────────────────────────────────
  /// Supporting text that sits below a heading or subheading.
  /// Provides context, not data.
  ///
  /// WHERE:
  ///   - Below a heading ("Manage all student enrollments and documents")
  ///   - Empty state messages ("No certificates issued yet")
  ///   - Confirmation dialog body text
  ///   - Secondary line in a list item (course name under student name)
  ///
  /// NEVER use for: labels, warnings, data values
  ///
  /// EXAMPLE:
  ///   Text(
  ///     'Manage all enrollments, track progress and issue certificates.',
  ///     style: AppTextStyles.description,
  ///   )
  static const TextStyle description = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: _slate700,
    height: 1.65,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 4. LABEL
  // ─────────────────────────────────────────────────────────────────────────────
  /// Identifies a field or a data point. Never stands alone — always paired
  /// with a value below it (form style) or beside it (inline style).
  ///
  /// WHERE:
  ///   Form style — above a TextField:
  ///     "Full Name *"
  ///     "Enrollment Date"
  ///
  ///   Inline style — left side of a key-value row:
  ///     "Fee :        ₹15,000"
  ///     "Payment :    Cash"
  ///     "Status :     Completed"
  ///
  /// RULE: Form style labels are used on input screens.
  ///       Inline style labels are used on detail/read-only screens.
  ///       Never mix both styles on the same screen.
  ///
  /// EXAMPLE:
  ///   Text('Full Name', style: AppTextStyles.label)      // above TextField
  ///   Text('Enrollment Date :', style: AppTextStyles.label) // inline
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: _slate500,
    letterSpacing: 0.1,
    height: 1.4,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 5. INFO  (Instructional / Contextual Hint)
  // ─────────────────────────────────────────────────────────────────────────────
  /// Explains functionality to the user. Answers "what does this do?" or
  /// "what happens if I tap this?". Always optional — the UI works without it.
  ///
  /// WHERE:
  ///   - Below a complex form field ("Student code is auto-generated on save")
  ///   - Inside an info banner on a screen
  ///     ("Setting a template as default will remove the current default")
  ///   - Tooltip-style text on a feature the user might not understand
  ///     ("Bulk issue will create certificates for all selected enrollments")
  ///   - Helper text on the certificate issuance page explaining template behavior
  ///
  /// STYLE: Uses a left blue border or an ℹ icon to distinguish from description.
  ///
  /// EXAMPLE:
  ///   Text(
  ///     'Only one template can be set as default at a time.',
  ///     style: AppTextStyles.info,
  ///   )
  static const TextStyle info = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: _blue600,
    height: 1.6,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 6a. WARNING  (Soft — needs attention, not blocking)
  // ─────────────────────────────────────────────────────────────────────────────
  /// Something the admin should notice and act on, but it's not an error.
  ///
  /// WHERE:
  ///   - Due fee on a student card ("Due ₹9,280")
  ///   - Enrollment status that's concerning ("Aborted", "Expelled")
  ///   - Unread enquiry indicator
  ///   - Certificate expiring soon
  ///
  /// EXAMPLE:
  ///   Text('Due ₹9,280', style: AppTextStyles.warning)
  ///   Text('Payment Pending', style: AppTextStyles.warning)
  static const TextStyle warning = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: _amber700,
    height: 1.4,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // 6b. WARNING CRITICAL  (Hard — error or blocked action)
  // ─────────────────────────────────────────────────────────────────────────────
  /// Something is wrong and action is blocked or data is invalid.
  ///
  /// WHERE:
  ///   - Form validation errors ("Mobile number is required")
  ///   - Certificate revoked status
  ///   - Failed bulk operation result
  ///
  /// EXAMPLE:
  ///   Text('Mobile number is required', style: AppTextStyles.warningCritical)
  ///   Text('Certificate Revoked', style: AppTextStyles.warningCritical)
  static const TextStyle warningCritical = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: _red600,
    height: 1.4,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // BONUS: infoValue — for data values (not the label, the actual value)
  // ─────────────────────────────────────────────────────────────────────────────
  /// The actual data sitting next to or below a label.
  /// Readable and prominent — this is what the admin is looking for.
  ///
  /// WHERE (always paired with a label):
  ///   "Fee :"         →  "₹15,000"          ← infoValue
  ///   "Student Code:" →  "STI202500001"      ← infoValue
  ///   "Issued On :"   →  "15 Jan 2025"       ← infoValue
  ///   "Method :"      →  "Cash"              ← infoValue
  ///
  /// EXAMPLE:
  ///   Text('₹15,000', style: AppTextStyles.infoValue)
  static const TextStyle infoValue = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _slate900,
    height: 1.4,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // BONUS: metadata — tiny secondary text, rarely the focus
  // ─────────────────────────────────────────────────────────────────────────────
  /// Very secondary text. IDs, timestamps, verification codes, record numbers.
  /// The user reads this occasionally, not at a glance.
  ///
  /// WHERE:
  ///   - "Created 2 hours ago" on any card
  ///   - Certificate number "CERT-2501-STI202500001-5-AB3D"
  ///   - Verification code "A7B9C2D4"
  ///   - "Updated by Admin · 3 Jan 2025"
  ///
  /// EXAMPLE:
  ///   Text('CERT-2501-STI202500001-5-AB3D', style: AppTextStyles.metadata)
  ///   Text('2 hours ago', style: AppTextStyles.metadata)
  static const TextStyle metadata = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _slate400,
    height: 1.4,
    letterSpacing: 0.2,
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // BONUS: amount — for monetary values (slightly larger, always prominent)
  // ─────────────────────────────────────────────────────────────────────────────
  /// Financial amounts that need to stand out from regular infoValue.
  ///
  /// WHERE:
  ///   - Transaction list rows (the ₹ amount)
  ///   - Student card due amount
  ///   - Dashboard total income/expense stats
  ///
  /// EXAMPLE:
  ///   Text('₹15,000', style: AppTextStyles.amount)
  ///   Text('₹9,280', style: AppTextStyles.amount.copyWith(color: _amber700))
  static const TextStyle amount = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: _slate900,
    letterSpacing: -0.2,
    height: 1.3,
  );
}


// ─────────────────────────────────────────────────────────────────────────────
// InfoBanner — reusable widget for the "info" role
// ─────────────────────────────────────────────────────────────────────────────
//
// Use this instead of raw Text() when showing instructional hints.
// The blue left border signals "this is helpful context" to the user.
//
// EXAMPLE:
//   InfoBanner(
//     message: 'Setting a template as default will remove the current default.',
//   )
//
class InfoBanner extends StatelessWidget {
  final String message;
  final IconData icon;

  const InfoBanner({
    super.key,
    required this.message,
    this.icon = Icons.info_outline_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF), // Blue 50
        borderRadius: BorderRadius.circular(8),
        border: const Border(
          left: BorderSide(color: Color(0xFF2563EB), width: 3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF2563EB)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: AppTextStyles.info),
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────────────────
// WarningBanner — reusable widget for soft warnings
// ─────────────────────────────────────────────────────────────────────────────
class WarningBanner extends StatelessWidget {
  final String message;
  final bool isCritical;

  const WarningBanner({
    super.key,
    required this.message,
    this.isCritical = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isCritical
        ? const Color(0xFFDC2626)
        : const Color(0xFFB45309);
    final bgColor = isCritical
        ? const Color(0xFFFEF2F2)
        : const Color(0xFFFFFBEB);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(color: color, width: 3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCritical
                ? Icons.error_outline_rounded
                : Icons.warning_amber_rounded,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: isCritical
                  ? AppTextStyles.warningCritical
                  : AppTextStyles.warning,
            ),
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────────────────
// LabelValueRow — reusable inline label + value row
// ─────────────────────────────────────────────────────────────────────────────
//
// Use on all detail/read-only screens.
//
// EXAMPLE:
//   LabelValueRow(label: 'Payment Method', value: 'Cash')
//   LabelValueRow(label: 'Due Amount', value: '₹9,280', isWarning: true)
//
class LabelValueRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isWarning;
  final bool isAmount;
  final TextStyle? valueStyle;

  const LabelValueRow({
    super.key,
    required this.label,
    required this.value,
    this.isWarning = false,
    this.isAmount = false,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle finalStyle = valueStyle ?? AppTextStyles.infoValue;
    if (isWarning) finalStyle = AppTextStyles.warning;
    if (isAmount) finalStyle = AppTextStyles.amount;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text('$label :', style: AppTextStyles.label),
          ),
          Expanded(
            child: Text(value, style: finalStyle),
          ),
        ],
      ),
    );
  }
}
