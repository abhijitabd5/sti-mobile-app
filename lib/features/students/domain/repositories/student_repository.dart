import '../entities/student.dart';
import '../entities/enrollment.dart';
import '../../../courses/domain/entities/course.dart';

abstract class StudentRepository {
  Future<List<Student>> getStudents({
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  });

  Future<Student> getStudentDetails(int id);

  Future<Student?> checkAadhaar(String aadhaarNumber);

  Future<Enrollment> enrollStudent({
    required Map<String, dynamic> studentData,
    required Map<String, dynamic> enrollmentData,
  });

  Future<void> uploadDocuments({
    required int studentId,
    required List<Map<String, dynamic>> documents,
  });

  Future<void> toggleStudentLogin(int id, bool allow);

  Future<void> deleteStudent(int id);

  Future<List<Course>> getAvailableCourses();

  Future<List<dynamic>> getPaymentHistory(int studentId, int enrollmentId);
}
