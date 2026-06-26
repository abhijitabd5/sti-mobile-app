import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/enrollment.dart';
import 'student_providers.dart';
import '../../../courses/domain/entities/course.dart';

part 'enrollment_provider.g.dart';

class EnrollmentState {
  final bool isLoading;
  final String? errorMessage;
  final Student? existingStudent;
  final String? lastCheckedAadhaar;
  final List<Course> availableCourses;
  final Enrollment? createdEnrollment;
  final bool enrollmentSuccess;

  const EnrollmentState({
    this.isLoading = false,
    this.errorMessage,
    this.existingStudent,
    this.lastCheckedAadhaar,
    this.availableCourses = const [],
    this.createdEnrollment,
    this.enrollmentSuccess = false,
  });

  EnrollmentState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    Student? existingStudent,
    bool clearStudent = false,
    String? lastCheckedAadhaar,
    List<Course>? availableCourses,
    Enrollment? createdEnrollment,
    bool? enrollmentSuccess,
  }) {
    return EnrollmentState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      existingStudent: clearStudent
          ? null
          : (existingStudent ?? this.existingStudent),
      lastCheckedAadhaar: lastCheckedAadhaar ?? this.lastCheckedAadhaar,
      availableCourses: availableCourses ?? this.availableCourses,
      createdEnrollment: createdEnrollment ?? this.createdEnrollment,
      enrollmentSuccess: enrollmentSuccess ?? this.enrollmentSuccess,
    );
  }
}

@riverpod
class EnrollmentNotifier extends _$EnrollmentNotifier {
  @override
  EnrollmentState build() {
    _loadCourses();
    return const EnrollmentState();
  }

  Future<void> _loadCourses() async {
    try {
      final courses = await ref
          .read(studentRepositoryProvider)
          .getAvailableCourses();
      state = state.copyWith(availableCourses: courses);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to load courses');
    }
  }

  Future<void> checkAadhaar(String aadhaar) async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      clearStudent: true,
      lastCheckedAadhaar: aadhaar,
    );
    try {
      final student = await ref
          .read(studentRepositoryProvider)
          .checkAadhaar(aadhaar);
      state = state.copyWith(isLoading: false, existingStudent: student);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> enroll({
    required Map<String, dynamic> studentData,
    required Map<String, dynamic> enrollmentData,
    required List<Map<String, dynamic>> documents,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repository = ref.read(studentRepositoryProvider);

      final enrollment = await repository.enrollStudent(
        studentData: studentData,
        enrollmentData: enrollmentData,
      );

      if (documents.isNotEmpty) {
        await repository.uploadDocuments(
          studentId: enrollment.studentInternalId,
          documents: documents,
        );
      }

      state = state.copyWith(
        isLoading: false,
        createdEnrollment: enrollment,
        enrollmentSuccess: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void reset() {
    state = const EnrollmentState();
    _loadCourses();
  }
}
