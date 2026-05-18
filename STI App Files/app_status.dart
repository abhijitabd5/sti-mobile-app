import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Earth Movers Academy — Status Component System
/// ─────────────────────────────────────────────────────────────────────────────
///
/// TWO components:
///
///   AppStatusBadge  — read-only pill. Shows a status, cannot be changed.
///   AppStatusToggle — interactive. Admin can switch between states.
///
/// USAGE — Static badges:
///   AppStatusBadge(status: EnrollmentStatus.ongoing)
///   AppStatusBadge(status: CertificateStatus.revoked)
///
/// USAGE — Toggle:
///   AppStatusToggle.active(
///     isActive: course.isActive,
///     onChanged: (val) => ref.read(...).toggleCourse(course.id),
///   )
///   AppStatusToggle.enquiry(
///     status: enquiry.status,
///     onChanged: (status) => ref.read(...).updateStatus(enquiry.id, status),
///   )
///
/// ─────────────────────────────────────────────────────────────────────────────


// ─────────────────────────────────────────────────────────────────────────────
// STATUS ENUMS — one per feature
// ─────────────────────────────────────────────────────────────────────────────

/// 2-state: Courses, Templates (active/inactive toggle)
enum ActiveStatus { active, inactive }

/// 4-state: Student enrollments (static badge only)
enum EnrollmentStatus { notStarted, ongoing, completed, aborted, expelled }

/// 3-state: Certificates (static badge only)
enum CertificateStatus { valid, revoked, expired }

/// 3-state: Enquiries (toggle — admin can change)
enum EnquiryStatus { unread, read, discard }

/// 2-state: Hard copy delivery (toggle)
enum DeliveryStatus { pending, delivered }


// ─────────────────────────────────────────────────────────────────────────────
// STATUS CONFIG — maps each enum value to visual properties
// ─────────────────────────────────────────────────────────────────────────────

class _StatusConfig {
  final String label;
  final Color Function(BuildContext) bg;
  final Color Function(BuildContext) text;
  final Color Function(BuildContext) border;
  final IconData? icon;

  const _StatusConfig({
    required this.label,
    required this.bg,
    required this.text,
    required this.border,
    this.icon,
  });
}

// Lookup tables — one per enum
final _activeStatusConfig = {
  ActiveStatus.active: _StatusConfig(
    label: 'Active',
    bg: AppColors.statusGreenBg,
    text: AppColors.statusGreenText,
    border: AppColors.statusGreenBorder,
    icon: Icons.check_circle_outline_rounded,
  ),
  ActiveStatus.inactive: _StatusConfig(
    label: 'Inactive',
    bg: AppColors.statusGrayBg,
    text: AppColors.statusGrayText,
    border: AppColors.statusGrayBorder,
    icon: Icons.remove_circle_outline_rounded,
  ),
};

final _enrollmentStatusConfig = {
  EnrollmentStatus.notStarted: _StatusConfig(
    label: 'Not Started',
    bg: AppColors.statusGrayBg,
    text: AppColors.statusGrayText,
    border: AppColors.statusGrayBorder,
    icon: Icons.schedule_rounded,
  ),
  EnrollmentStatus.ongoing: _StatusConfig(
    label: 'Ongoing',
    bg: AppColors.statusAmberBg,
    text: AppColors.statusAmberText,
    border: AppColors.statusAmberBorder,
    icon: Icons.play_circle_outline_rounded,
  ),
  EnrollmentStatus.completed: _StatusConfig(
    label: 'Completed',
    bg: AppColors.statusGreenBg,
    text: AppColors.statusGreenText,
    border: AppColors.statusGreenBorder,
    icon: Icons.check_circle_outline_rounded,
  ),
  EnrollmentStatus.aborted: _StatusConfig(
    label: 'Aborted',
    bg: AppColors.statusRedBg,
    text: AppColors.statusRedText,
    border: AppColors.statusRedBorder,
    icon: Icons.cancel_outlined,
  ),
  EnrollmentStatus.expelled: _StatusConfig(
    label: 'Expelled',
    bg: AppColors.statusRedBg,
    text: AppColors.statusRedText,
    border: AppColors.statusRedBorder,
    icon: Icons.block_rounded,
  ),
};

final _certificateStatusConfig = {
  CertificateStatus.valid: _StatusConfig(
    label: 'Valid',
    bg: AppColors.statusGreenBg,
    text: AppColors.statusGreenText,
    border: AppColors.statusGreenBorder,
    icon: Icons.verified_outlined,
  ),
  CertificateStatus.revoked: _StatusConfig(
    label: 'Revoked',
    bg: AppColors.statusRedBg,
    text: AppColors.statusRedText,
    border: AppColors.statusRedBorder,
    icon: Icons.cancel_outlined,
  ),
  CertificateStatus.expired: _StatusConfig(
    label: 'Expired',
    bg: AppColors.statusGrayBg,
    text: AppColors.statusGrayText,
    border: AppColors.statusGrayBorder,
    icon: Icons.timer_off_outlined,
  ),
};

final _enquiryStatusConfig = {
  EnquiryStatus.unread: _StatusConfig(
    label: 'Unread',
    bg: AppColors.statusAmberBg,
    text: AppColors.statusAmberText,
    border: AppColors.statusAmberBorder,
    icon: Icons.mark_email_unread_outlined,
  ),
  EnquiryStatus.read: _StatusConfig(
    label: 'Read',
    bg: AppColors.statusBlueBg,
    text: AppColors.statusBlueText,
    border: AppColors.statusBlueBorder,
    icon: Icons.mark_email_read_outlined,
  ),
  EnquiryStatus.discard: _StatusConfig(
    label: 'Discarded',
    bg: AppColors.statusGrayBg,
    text: AppColors.statusGrayText,
    border: AppColors.statusGrayBorder,
    icon: Icons.delete_outline_rounded,
  ),
};

final _deliveryStatusConfig = {
  DeliveryStatus.pending: _StatusConfig(
    label: 'Pending',
    bg: AppColors.statusAmberBg,
    text: AppColors.statusAmberText,
    border: AppColors.statusAmberBorder,
    icon: Icons.local_shipping_outlined,
  ),
  DeliveryStatus.delivered: _StatusConfig(
    label: 'Delivered',
    bg: AppColors.statusGreenBg,
    text: AppColors.statusGreenText,
    border: AppColors.statusGreenBorder,
    icon: Icons.done_all_rounded,
  ),
};


// ─────────────────────────────────────────────────────────────────────────────
// BADGE SIZE
// ─────────────────────────────────────────────────────────────────────────────

enum StatusBadgeSize {
  small,  // 11px — for tight list rows, secondary info
  medium, // 12px — default, most cards
  large,  // 13px — detail screens, prominent display
}


// ─────────────────────────────────────────────────────────────────────────────
// AppStatusBadge — READ ONLY
// ─────────────────────────────────────────────────────────────────────────────

class AppStatusBadge extends StatelessWidget {
  final _StatusConfig _config;
  final StatusBadgeSize size;
  final bool showIcon;

  // ── Enrollment (5 states) ────────────────────────────────────────────────────
  AppStatusBadge.enrollment(
    EnrollmentStatus status, {
    super.key,
    this.size = StatusBadgeSize.medium,
    this.showIcon = true,
  }) : _config = _enrollmentStatusConfig[status]!;

  // ── Certificate (3 states) ───────────────────────────────────────────────────
  AppStatusBadge.certificate(
    CertificateStatus status, {
    super.key,
    this.size = StatusBadgeSize.medium,
    this.showIcon = true,
  }) : _config = _certificateStatusConfig[status]!;

  // ── Active/Inactive (2 states) ───────────────────────────────────────────────
  // Use this as a static badge when you only need to display, not toggle.
  AppStatusBadge.active(
    ActiveStatus status, {
    super.key,
    this.size = StatusBadgeSize.medium,
    this.showIcon = true,
  }) : _config = _activeStatusConfig[status]!;

  // ── Enquiry (3 states) ───────────────────────────────────────────────────────
  AppStatusBadge.enquiry(
    EnquiryStatus status, {
    super.key,
    this.size = StatusBadgeSize.medium,
    this.showIcon = true,
  }) : _config = _enquiryStatusConfig[status]!;

  // ── Delivery (2 states) ──────────────────────────────────────────────────────
  AppStatusBadge.delivery(
    DeliveryStatus status, {
    super.key,
    this.size = StatusBadgeSize.medium,
    this.showIcon = true,
  }) : _config = _deliveryStatusConfig[status]!;

  @override
  Widget build(BuildContext context) {
    final (fontSize, iconSize, hPad, vPad) = switch (size) {
      StatusBadgeSize.small  => (10.0, 10.0, 6.0, 3.0),
      StatusBadgeSize.medium => (11.0, 12.0, 8.0, 4.0),
      StatusBadgeSize.large  => (13.0, 14.0, 10.0, 5.0),
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        color: _config.bg(context),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: _config.border(context),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon && _config.icon != null) ...[
            Icon(
              _config.icon,
              size: iconSize,
              color: _config.text(context),
            ),
            SizedBox(width: hPad * 0.5),
          ],
          Text(
            _config.label,
            style: AppTextStyles.label.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: _config.text(context),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}


// ─────────────────────────────────────────────────────────────────────────────
// AppStatusToggle — INTERACTIVE
// ─────────────────────────────────────────────────────────────────────────────
//
// Two visual modes:
//   chipMode: false (default) — shows current badge + Flutter Switch side by side
//   chipMode: true            — shows segmented chip group, admin taps to switch
//
// chipMode = false is best for 2-state toggles (active/inactive, delivered/pending)
// chipMode = true  is best for 3-state toggles (enquiry: unread/read/discard)
//

class AppStatusToggle extends StatelessWidget {
  final String _currentLabel;
  final Color Function(BuildContext) _currentBg;
  final Color Function(BuildContext) _currentText;
  final Color Function(BuildContext) _currentBorder;
  final IconData? _currentIcon;

  final bool _isChipMode;
  final List<_ToggleOption>? _options;
  final VoidCallback? _onToggle;   // for 2-state switch mode

  final bool isLoading;

  // ── 2-state toggle: Active / Inactive (course, template) ────────────────────
  //    Shows badge + switch
  AppStatusToggle.active({
    super.key,
    required bool isActive,
    required ValueChanged<bool> onChanged,
    this.isLoading = false,
  })  : _currentLabel  = isActive ? 'Active' : 'Inactive',
        _currentBg     = isActive ? AppColors.statusGreenBg : AppColors.statusGrayBg,
        _currentText   = isActive ? AppColors.statusGreenText : AppColors.statusGrayText,
        _currentBorder = isActive ? AppColors.statusGreenBorder : AppColors.statusGrayBorder,
        _currentIcon   = isActive
            ? Icons.check_circle_outline_rounded
            : Icons.remove_circle_outline_rounded,
        _isChipMode = false,
        _options    = null,
        _onToggle   = () => onChanged(!isActive);

  // ── 2-state toggle: Hard copy delivery ──────────────────────────────────────
  AppStatusToggle.delivery({
    super.key,
    required bool isDelivered,
    required ValueChanged<bool> onChanged,
    this.isLoading = false,
  })  : _currentLabel  = isDelivered ? 'Delivered' : 'Pending',
        _currentBg     = isDelivered ? AppColors.statusGreenBg : AppColors.statusAmberBg,
        _currentText   = isDelivered ? AppColors.statusGreenText : AppColors.statusAmberText,
        _currentBorder = isDelivered ? AppColors.statusGreenBorder : AppColors.statusAmberBorder,
        _currentIcon   = isDelivered
            ? Icons.done_all_rounded
            : Icons.local_shipping_outlined,
        _isChipMode = false,
        _options    = null,
        _onToggle   = () => onChanged(!isDelivered);

  // ── 3-state chip: Enquiry status ─────────────────────────────────────────────
  //    Shows 3 chips, admin taps the desired state
  AppStatusToggle.enquiry({
    super.key,
    required EnquiryStatus status,
    required ValueChanged<EnquiryStatus> onChanged,
    this.isLoading = false,
  })  : _currentLabel  = _enquiryStatusConfig[status]!.label,
        _currentBg     = _enquiryStatusConfig[status]!.bg,
        _currentText   = _enquiryStatusConfig[status]!.text,
        _currentBorder = _enquiryStatusConfig[status]!.border,
        _currentIcon   = _enquiryStatusConfig[status]!.icon,
        _isChipMode = true,
        _options    = [
          _ToggleOption(
            label: 'Unread',
            icon: Icons.mark_email_unread_outlined,
            isSelected: status == EnquiryStatus.unread,
            bg: AppColors.statusAmberBg,
            text: AppColors.statusAmberText,
            border: AppColors.statusAmberBorder,
            onTap: () => onChanged(EnquiryStatus.unread),
          ),
          _ToggleOption(
            label: 'Read',
            icon: Icons.mark_email_read_outlined,
            isSelected: status == EnquiryStatus.read,
            bg: AppColors.statusBlueBg,
            text: AppColors.statusBlueText,
            border: AppColors.statusBlueBorder,
            onTap: () => onChanged(EnquiryStatus.read),
          ),
          _ToggleOption(
            label: 'Discard',
            icon: Icons.delete_outline_rounded,
            isSelected: status == EnquiryStatus.discard,
            bg: AppColors.statusGrayBg,
            text: AppColors.statusGrayText,
            border: AppColors.statusGrayBorder,
            onTap: () => onChanged(EnquiryStatus.discard),
          ),
        ],
        _onToggle = null;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        width: 24, height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    return _isChipMode
        ? _buildChipGroup(context)
        : _buildSwitchRow(context);
  }

  // Switch row: [Badge] ─────────── [Switch]
  Widget _buildSwitchRow(BuildContext context) {
    final isActive = _currentLabel == 'Active' || _currentLabel == 'Delivered';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Current status badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _currentBg(context),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: _currentBorder(context), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_currentIcon != null) ...[
                Icon(_currentIcon, size: 12, color: _currentText(context)),
                const SizedBox(width: 4),
              ],
              Text(
                _currentLabel,
                style: AppTextStyles.label.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _currentText(context),
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        // Switch
        Transform.scale(
          scale: 0.8,
          alignment: Alignment.centerRight,
          child: Switch(
            value: isActive,
            onChanged: _onToggle != null ? (_) => _onToggle!() : null,
            activeColor: Colors.white,
            activeTrackColor: AppColors.toggleActiveTrack(context),
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppColors.toggleInactiveTrack(context),
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          ),
        ),
      ],
    );
  }

  // Chip group: [Unread] [Read] [Discard]
  Widget _buildChipGroup(BuildContext context) {
    if (_options == null) return const SizedBox.shrink();

    return Wrap(
      spacing: 6,
      children: _options!.map((opt) => _buildChip(context, opt)).toList(),
    );
  }

  Widget _buildChip(BuildContext context, _ToggleOption opt) {
    return GestureDetector(
      onTap: opt.isSelected ? null : opt.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: opt.isSelected
              ? opt.bg(context)
              : AppColors.surface(context),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: opt.isSelected
                ? opt.border(context)
                : AppColors.border(context),
            width: opt.isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              opt.icon,
              size: 12,
              color: opt.isSelected
                  ? opt.text(context)
                  : AppColors.textMuted(context),
            ),
            const SizedBox(width: 4),
            Text(
              opt.label,
              style: AppTextStyles.label.copyWith(
                fontSize: 11,
                fontWeight: opt.isSelected ? FontWeight.w700 : FontWeight.w500,
                color: opt.isSelected
                    ? opt.text(context)
                    : AppColors.textMuted(context),
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Internal model for chip group options
class _ToggleOption {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color Function(BuildContext) bg;
  final Color Function(BuildContext) text;
  final Color Function(BuildContext) border;
  final VoidCallback onTap;

  const _ToggleOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.bg,
    required this.text,
    required this.border,
    required this.onTap,
  });
}


// ─────────────────────────────────────────────────────────────────────────────
// QUICK USAGE REFERENCE
// ─────────────────────────────────────────────────────────────────────────────
//
// STATIC BADGES (read-only display):
//   AppStatusBadge.enrollment(EnrollmentStatus.ongoing)
//   AppStatusBadge.enrollment(EnrollmentStatus.completed)
//   AppStatusBadge.enrollment(EnrollmentStatus.aborted, size: StatusBadgeSize.small)
//   AppStatusBadge.certificate(CertificateStatus.valid)
//   AppStatusBadge.certificate(CertificateStatus.revoked)
//   AppStatusBadge.certificate(CertificateStatus.expired)
//   AppStatusBadge.active(ActiveStatus.active)    // when just displaying
//   AppStatusBadge.enquiry(EnquiryStatus.unread)  // when just displaying
//   AppStatusBadge.delivery(DeliveryStatus.pending)
//
// TOGGLES (admin can change):
//   AppStatusToggle.active(
//     isActive: course.isActive,
//     onChanged: (val) => ref.read(courseProvider.notifier).toggle(course.id),
//   )
//
//   AppStatusToggle.active(      // same widget for templates
//     isActive: template.isActive,
//     onChanged: (val) => ref.read(templateProvider.notifier).toggle(template.id),
//     isLoading: state.isTogglingId == template.id,
//   )
//
//   AppStatusToggle.delivery(
//     isDelivered: certificate.hardCopyDelivered,
//     onChanged: (val) => ref.read(certProvider.notifier).markDelivered(cert.id),
//   )
//
//   AppStatusToggle.enquiry(
//     status: enquiry.status,         // EnquiryStatus enum value
//     onChanged: (newStatus) =>
//       ref.read(enquiryProvider.notifier).updateStatus(enquiry.id, newStatus),
//   )
//
// SIZES:
//   StatusBadgeSize.small  — tight list rows, secondary info lines
//   StatusBadgeSize.medium — default, most cards (default value)
//   StatusBadgeSize.large  — detail screens
//
// ICON:
//   showIcon: false — if space is very tight (e.g. inside a data table cell)
