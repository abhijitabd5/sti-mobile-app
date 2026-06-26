import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_drawer.dart';
import '../../../../core/widgets/app_status.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_inputs.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/navigation/app_router.dart';
import '../providers/student_list_provider.dart';
import '../providers/enrollment_provider.dart';
import '../../domain/entities/student.dart';

class StudentListScreen extends ConsumerStatefulWidget {
  const StudentListScreen({super.key});

  @override
  ConsumerState<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends ConsumerState<StudentListScreen> {
  final _searchController = TextEditingController();
  bool _isFilterExpanded = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(studentListNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background(context),
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(
          'Student Management',
          style: AppTextStyles.heading.copyWith(fontSize: 20),
        ),
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary(context)),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh_rounded,
              color: AppColors.textPrimary(context),
            ),
            onPressed: () => ref
                .read(studentListNotifierProvider.notifier)
                .fetchStudents(refresh: true),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(context),
          _buildFilters(context, state),
          Expanded(child: _buildStudentList(context, state)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppColors.surface(context),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'All Students',
                      style: AppTextStyles.subheading.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Manage enrollments and profiles',
                      style: AppTextStyles.metadata.copyWith(
                        color: AppColors.textLabel(context),
                      ),
                    ),
                  ],
                ),
              ),
              AppButton.primary(
                text: 'Enroll Student',
                size: AppButtonSize.small,
                icon: const Icon(
                  Icons.add_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                onPressed: () => _showAadhaarCheckModal(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(BuildContext context, StudentListState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        border: Border(bottom: BorderSide(color: AppColors.border(context))),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => ref
                        .read(studentListNotifierProvider.notifier)
                        .updateSearch(val),
                    decoration: InputDecoration(
                      hintText: 'Search by name, ID or mobile...',
                      hintStyle: AppTextStyles.metadata,
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 20,
                        color: AppColors.textLabel(context),
                      ),
                      filled: true,
                      fillColor: AppColors.background(context),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.border(context),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.border(context),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () =>
                    setState(() => _isFilterExpanded = !_isFilterExpanded),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _isFilterExpanded
                        ? AppColors.primary.withOpacity(0.1)
                        : AppColors.background(context),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _isFilterExpanded
                          ? AppColors.primary
                          : AppColors.border(context),
                    ),
                  ),
                  child: Icon(
                    Icons.filter_list_rounded,
                    size: 20,
                    color: _isFilterExpanded
                        ? AppColors.primary
                        : AppColors.textPrimary(context),
                  ),
                ),
              ),
            ],
          ),
          if (_isFilterExpanded) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppDatePickerField(
                    hint: 'Created From',
                    selectedDate: state.fromDate,
                    onDateSelected: (date) => ref
                        .read(studentListNotifierProvider.notifier)
                        .updateDateRange(date, state.toDate),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppDatePickerField(
                    hint: 'Created To',
                    selectedDate: state.toDate,
                    onDateSelected: (date) => ref
                        .read(studentListNotifierProvider.notifier)
                        .updateDateRange(state.fromDate, date),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    _searchController.clear();
                    ref
                        .read(studentListNotifierProvider.notifier)
                        .clearFilters();
                  },
                  child: Text(
                    'Clear Filters',
                    style: AppTextStyles.metadata.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStudentList(BuildContext context, StudentListState state) {
    if (state.isLoading && state.students.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.students.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 64,
              color: AppColors.textMuted(context),
            ),
            const SizedBox(height: 16),
            Text('No students found', style: AppTextStyles.subheading),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or filters',
              style: AppTextStyles.metadata,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: state.students.length + (state.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.students.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final student = state.students[index];
        return _buildStudentCard(context, student);
      },
    );
  }

  Widget _buildStudentCard(BuildContext context, Student student) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      onTap: () {
        // Navigate to details
      },
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Text(
                  student.name[0].toUpperCase(),
                  style: AppTextStyles.subheading.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          student.name,
                          style: AppTextStyles.label.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          student.studentId,
                          style: AppTextStyles.metadata.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      student.mobile,
                      style: AppTextStyles.metadata.copyWith(
                        color: AppColors.textLabel(context),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _getFeeStatusBadge(student.feeStatus ?? 'Due'),
                        Row(
                          children: [
                            Text(
                              'Login',
                              style: AppTextStyles.metadata.copyWith(
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(width: 4),
                            SizedBox(
                              height: 24,
                              child: Transform.scale(
                                scale: 0.7,
                                child: Switch(
                                  value: student.allowLogin,
                                  onChanged: (val) => ref
                                      .read(
                                        studentListNotifierProvider.notifier,
                                      )
                                      .toggleLogin(student.id, val),
                                  activeColor: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Joined: ${DateFormat('dd MMM yyyy').format(student.createdDateTime ?? DateTime.now())}',
                style: AppTextStyles.metadata.copyWith(fontSize: 11),
              ),
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.edit_outlined,
                    color: AppColors.primary,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _ActionButton(
                    icon: Icons.file_present_rounded,
                    color: const Color(0xFF8B5CF6),
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _ActionButton(
                    icon: Icons.delete_outline_rounded,
                    color: const Color(0xFFDC2626),
                    onTap: () => _confirmDelete(context, student),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getFeeStatusBadge(String status) {
    if (status.toLowerCase() == 'paid') {
      return AppStatusBadge.active(
        ActiveStatus.active,
        size: StatusBadgeSize.small,
      ); // Green
    } else if (status.toLowerCase() == 'overdue') {
      return AppStatusBadge.active(
        ActiveStatus.inactive,
        size: StatusBadgeSize.small,
      ); // Gray/Red?
    } else {
      return AppStatusBadge.enquiry(
        EnquiryStatus.unread,
        size: StatusBadgeSize.small,
      ); // Amber/Due
    }
  }

  void _showAadhaarCheckModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AadhaarCheckModal(),
    );
  }

  void _confirmDelete(BuildContext context, dynamic student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text(
          'Are you sure you want to delete ${student.name} (${student.studentId})? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref
                  .read(studentListNotifierProvider.notifier)
                  .deleteStudent(student.id);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Aadhaar Check Modal
// ─────────────────────────────────────────────────────────────────────────────

class AadhaarCheckModal extends ConsumerStatefulWidget {
  const AadhaarCheckModal({super.key});

  @override
  ConsumerState<AadhaarCheckModal> createState() => _AadhaarCheckModalState();
}

class _AadhaarCheckModalState extends ConsumerState<AadhaarCheckModal> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enrollmentState = ref.watch(enrollmentNotifierProvider);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: AppColors.surface(context),
      title: Text('Check Aadhaar Number', style: AppTextStyles.subheading),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const InfoBanner(
              message:
                  'Check if student is already registered with their 12-digit Aadhaar number.',
            ),
            const SizedBox(height: 20),
            AppTextField(
              controller: _controller,
              label: 'Aadhaar Number',
              hint: '0000 0000 0000',
              prefixIcon: const Icon(Icons.badge_outlined),
              required: true,
              type: AppTextFieldType.number,
              maxLength: 12,
              validator: (val) {
                if (val == null || val.length != 12)
                  return 'Enter 12-digit Aadhaar';
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: enrollmentState.isLoading
              ? null
              : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        AppButton.primary(
          text: 'Check Aadhaar',
          size: AppButtonSize.small,
          isLoading: enrollmentState.isLoading,
          onPressed: _handleCheck,
        ),
      ],
    );
  }

  Future<void> _handleCheck() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(enrollmentNotifierProvider.notifier)
        .checkAadhaar(_controller.text);

    if (mounted) {
      final state = ref.read(enrollmentNotifierProvider);
      if (state.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      Navigator.pop(context); // Close modal
      Navigator.pushNamed(context, AppRouter.enrollment);
    }
  }
}
