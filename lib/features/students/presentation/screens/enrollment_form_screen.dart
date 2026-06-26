import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_inputs.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/navigation/app_router.dart';
import '../../../../services/logger_service.dart';
import '../providers/enrollment_provider.dart';
import '../../../courses/domain/entities/course.dart';
import '../../../auth/domain/entities/user.dart';

class EnrollmentFormScreen extends ConsumerStatefulWidget {
  const EnrollmentFormScreen({super.key});

  @override
  ConsumerState<EnrollmentFormScreen> createState() =>
      _EnrollmentFormScreenState();
}

class _EnrollmentFormScreenState extends ConsumerState<EnrollmentFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Section 1: Student Info
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _fatherController = TextEditingController();
  final _motherController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();
  DateTime? _dob;
  String? _gender;
  String? _state;

  // Section 2: Course Selection
  Course? _selectedCourse;
  DateTime _enrollmentDate = DateTime.now();
  String _status = 'Ongoing';

  // Section 3: Fee Calculation
  bool _hostelOpted = false;
  bool _messOpted = false;
  final _extraDiscountController = TextEditingController(text: '0');
  final _paidAmountController = TextEditingController(text: '0');
  String _paymentMethod = 'Cash';

  // Section 4: Documents
  final List<Map<String, dynamic>> _documents = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final enrollmentState = ref.read(enrollmentNotifierProvider);
      final existingStudent = enrollmentState.existingStudent;
      if (existingStudent != null) {
        _nameController.text = existingStudent.name;
        _mobileController.text = existingStudent.mobile;
        _fatherController.text = existingStudent.fatherName ?? '';
        _motherController.text = existingStudent.motherName ?? '';
        _emailController.text = existingStudent.email ?? '';
        _addressController.text = existingStudent.address ?? '';
        _cityController.text = existingStudent.city ?? '';
        _pincodeController.text = existingStudent.pincode ?? '';
        _dob = existingStudent.dob is DateTime ? existingStudent.dob : null;
        _gender = existingStudent.gender ?? 'Male';
        _state = existingStudent.state ?? 'Jharkhand';
        setState(() {});
      }
    });

    _extraDiscountController.addListener(_calculateFees);
    _paidAmountController.addListener(_calculateFees);
  }

  void _calculateFees() {
    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _fatherController.dispose();
    _motherController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _extraDiscountController.dispose();
    _paidAmountController.dispose();
    super.dispose();
  }

  double get _totalPayable {
    if (_selectedCourse == null) return 0;
    final base = _selectedCourse!.fee;
    final discount = _selectedCourse!.discountAmount;
    final hostel = _hostelOpted ? _selectedCourse!.hostel : 0.0;
    final mess = _messOpted ? _selectedCourse!.mess : 0.0;
    final extraDiscount = double.tryParse(_extraDiscountController.text) ?? 0.0;

    return (base - discount - extraDiscount) + hostel + mess;
  }

  double get _dueAmount {
    final paid = double.tryParse(_paidAmountController.text) ?? 0;
    return _totalPayable - paid;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(enrollmentNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: Text(
          state.existingStudent != null
              ? 'Enroll Existing Student'
              : 'Enroll New Student',
          style: AppTextStyles.heading.copyWith(fontSize: 18),
        ),
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary(context)),
      ),
      body: state.isLoading && state.availableCourses.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildStudentInfoSection(context, state),
                    const SizedBox(height: 24),
                    _buildCourseSelectionSection(context, state),
                    const SizedBox(height: 24),
                    _buildFeeCalculationSection(context),
                    const SizedBox(height: 24),
                    _buildDocumentsSection(context),
                    const SizedBox(height: 32),
                    _buildFormActions(context, state),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildStudentInfoSection(BuildContext context, EnrollmentState state) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSectionHeader(
            title: 'Section 1: Student Information',
            icon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 20),
          AppTextField(
            controller: TextEditingController(
              text: state.lastCheckedAadhaar ?? '',
            ),
            label: 'Aadhaar Number',
            readOnly: true,
            fillColor: AppColors.border(context).withOpacity(0.2),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _nameController,
            label: 'Student Name',
            hint: 'Full Name',
            required: true,
            validator: (v) => v!.isEmpty ? 'Name required' : null,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _mobileController,
            label: 'Mobile',
            hint: '10 digits',
            required: true,
            type: AppTextFieldType.phone,
          ),
          const SizedBox(height: 16),
          AppDatePickerField(
            label: 'Date of Birth',
            hint: 'Select Date',
            required: true,
            selectedDate: _dob,
            onDateSelected: (date) => setState(() => _dob = date),
          ),
          const SizedBox(height: 16),
          AppDropdown<String>(
            label: 'Gender',
            hint: 'Select',
            required: true,
            value: _gender,
            items: [
              'Male',
              'Female',
              'Other',
            ].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
            onChanged: (v) => setState(() => _gender = v),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _fatherController,
            label: 'Father\'s Name',
            hint: 'Full Name',
            required: true,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _addressController,
            label: 'Full Address',
            hint: 'House No, Street, Village/Area',
            required: true,
            maxLines: 2,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _cityController,
                  label: 'City',
                  hint: 'City Name',
                  required: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: AppTextField(
                  controller: _pincodeController,
                  label: 'Pincode',
                  hint: '6 digits',
                  required: true,
                  type: AppTextFieldType.number,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCourseSelectionSection(
    BuildContext context,
    EnrollmentState state,
  ) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSectionHeader(
            title: 'Section 2: Course Selection',
            icon: Icons.book_outlined,
          ),
          const SizedBox(height: 20),
          AppDropdown<Course>(
            label: 'Select Course',
            hint: 'Choose a training program',
            required: true,
            value: _selectedCourse,
            items: state.availableCourses
                .map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Text('${c.name} (₹${c.fee.toInt()})'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _selectedCourse = v),
          ),
          if (_selectedCourse != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  LabelValueRow(
                    label: 'Base Fee',
                    value: '₹${_selectedCourse!.fee.toInt()}',
                  ),
                  const SizedBox(height: 4),
                  LabelValueRow(
                    label: 'Standard Discount',
                    value: '${_selectedCourse!.discountPercentage}%',
                  ),
                  const SizedBox(height: 4),
                  LabelValueRow(
                    label: 'Hostel Facility',
                    value: '₹${_selectedCourse!.hostel.toInt()}/mo',
                  ),
                  const SizedBox(height: 4),
                  LabelValueRow(
                    label: 'Mess Facility',
                    value: '₹${_selectedCourse!.mess.toInt()}/mo',
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          AppDatePickerField(
            label: 'Enrollment Date',
            hint: 'Today',
            required: true,
            selectedDate: _enrollmentDate,
            onDateSelected: (date) => setState(() => _enrollmentDate = date),
          ),
          const SizedBox(height: 16),
          AppDropdown<String>(
            label: 'Status',
            hint: 'Ongoing',
            required: true,
            value: _status,
            items: [
              'Ongoing',
              'Not Started',
              'Completed',
              'Aborted',
            ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => _status = v!),
          ),
        ],
      ),
    );
  }

  Widget _buildFeeCalculationSection(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSectionHeader(
            title: 'Section 3: Fee Calculation',
            icon: Icons.payments_outlined,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: CheckboxListTile(
                  value: _hostelOpted,
                  onChanged: (v) => setState(() => _hostelOpted = v!),
                  title: Text('Hostel Opted', style: AppTextStyles.label),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: AppColors.primary,
                ),
              ),
              Expanded(
                child: CheckboxListTile(
                  value: _messOpted,
                  onChanged: (v) => setState(() => _messOpted = v!),
                  title: Text('Mess Opted', style: AppTextStyles.label),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _extraDiscountController,
            label: 'Extra Discount Amount (₹)',
            hint: '0',
            type: AppTextFieldType.number,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Column(
              children: [
                LabelValueRow(
                  label: 'Total Payable Fee',
                  value: '₹${_totalPayable.toInt()}',
                  valueStyle: AppTextStyles.subheading.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(height: 1),
                ),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: _paidAmountController,
                        label: 'Paid Amount (₹)',
                        hint: '0',
                        type: AppTextFieldType.number,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Due Amount', style: AppTextStyles.metadata),
                          Text(
                            '₹${_dueAmount.toInt()}',
                            style: AppTextStyles.subheading.copyWith(
                              color: _dueAmount > 0
                                  ? const Color(0xFFF59E0B)
                                  : const Color(0xFF10B981),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsSection(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSectionHeader(
            title: 'Section 4: Documents Upload',
            icon: Icons.upload_file_rounded,
          ),
          const SizedBox(height: 16),
          const InfoBanner(
            message:
                'Upload Aadhaar, PAN or Certificates. JPG, PNG or PDF accepted.',
          ),
          const SizedBox(height: 20),

          ..._documents.asMap().entries.map((entry) {
            final index = entry.key;
            final doc = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: AppCard(
                padding: const EdgeInsets.all(12),
                backgroundColor: AppColors.background(context),
                showBorder: true,
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AppDropdown<String>(
                            hint: 'Doc Type',
                            value: doc['type'],
                            items:
                                [
                                      'Aadhaar Card',
                                      'PAN Card',
                                      'Passport Photo',
                                      'SSC Certificate',
                                      'HSC Certificate',
                                    ]
                                    .map(
                                      (t) => DropdownMenuItem(
                                        value: t,
                                        child: Text(
                                          t,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (v) =>
                                setState(() => _documents[index]['type'] = v),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 20,
                          ),
                          onPressed: () =>
                              setState(() => _documents.removeAt(index)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AppFilePicker(
                      label: 'Select File',
                      fileName: doc['name'],
                      onPick: () => _pickDocument(index),
                      onRemove: () =>
                          setState(() => _documents[index]['file'] = null),
                    ),
                  ],
                ),
              ),
            );
          }),

          AppButton.outline(
            text: 'Add More Document',
            icon: const Icon(Icons.add_rounded, size: 18),
            onPressed: () => setState(
              () => _documents.add({
                'type': 'Aadhaar Card',
                'file': null,
                'name': null,
              }),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDocument(int index) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'pdf'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _documents[index]['file'] = result.files.single.path;
        _documents[index]['name'] = result.files.single.name;
      });
    }
  }

  Widget _buildFormActions(BuildContext context, EnrollmentState state) {
    return Row(
      children: [
        Expanded(
          child: AppButton.outline(
            text: 'Cancel',
            onPressed: () => Navigator.pop(context),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: AppButton.primary(
            text: 'Enroll Student',
            isLoading: state.isLoading,
            onPressed: _submitForm,
          ),
        ),
      ],
    );
  }

  void _submitForm() async {
    LoggerService.info('EnrollmentFormScreen: Submitting form...');
    if (!_formKey.currentState!.validate()) {
      LoggerService.warning('EnrollmentFormScreen: Form validation failed.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields correctly.'), backgroundColor: Colors.orange),
      );
      return;
    }
    
    if (_selectedCourse == null) {
      LoggerService.warning('EnrollmentFormScreen: Course selection is null.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a course'), backgroundColor: Colors.orange),
      );
      return;
    }

    final aadhaar = ref.read(enrollmentNotifierProvider).lastCheckedAadhaar;
    if (aadhaar == null) {
      LoggerService.warning('EnrollmentFormScreen: Aadhaar number is null.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aadhaar number missing'), backgroundColor: Colors.orange),
      );
      return;
    }

    final studentData = {
      'name': _nameController.text,
      'mobile': _mobileController.text,
      'aadhaar_number': aadhaar,
      'father_name': _fatherController.text,
      'mother_name': _motherController.text,
      'date_of_birth': _dob?.toIso8601String(),
      'gender': _gender,
      'email': _emailController.text,
      'address': _addressController.text,
      'city': _cityController.text,
      'pincode': _pincodeController.text,
      'state': _state ?? 'West Bengal',
    };

    final enrollmentData = {
      'course_id': _selectedCourse!.id,
      'status': _status,
      'enrollment_date': _enrollmentDate.toIso8601String(),
      'total_fee': _totalPayable,
      'paid_amount': double.tryParse(_paidAmountController.text) ?? 0,
      'due_amount': _dueAmount,
      'extra_discount': double.tryParse(_extraDiscountController.text) ?? 0,
      'hostel_opted': _hostelOpted,
      'mess_opted': _messOpted,
    };

    // Filter out incomplete documents
    final docFiles = _documents
        .where((d) => d['file'] != null && d['type'] != null)
        .map((d) => {'type': d['type'], 'file_path': d['file']})
        .toList();

    LoggerService.info('EnrollmentFormScreen: Sending enrollment payload...');
    await ref
        .read(enrollmentNotifierProvider.notifier)
        .enroll(
          studentData: studentData,
          enrollmentData: enrollmentData,
          documents: docFiles,
        );

    if (mounted) {
      final state = ref.read(enrollmentNotifierProvider);
      if (state.enrollmentSuccess) {
        LoggerService.info('EnrollmentFormScreen: Enrollment successful!');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enrollment Successful!'), backgroundColor: Colors.green),
        );
        Navigator.pushReplacementNamed(context, AppRouter.dashboard);
      } else if (state.errorMessage != null) {
        LoggerService.error('EnrollmentFormScreen: Enrollment failed. Error: ${state.errorMessage}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
        );
      }
    }
  }
}
