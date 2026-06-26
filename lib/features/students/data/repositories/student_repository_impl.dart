import 'package:dio/dio.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/utils/error_handler.dart';
import '../../../courses/domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';
import '../datasources/student_remote_datasource.dart';
import '../models/student_dto.dart';
import '../models/enrollment_dto.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemoteDataSource _remoteDataSource;

  StudentRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Student>> getStudents({
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) async {
    try {
      final paginated = await _remoteDataSource.getStudents(
        query: query,
        fromDate: fromDate,
        toDate: toDate,
        limit: limit,
        offset: offset,
      );
      return paginated.data.map((dto) => dto.toEntity()).toList();
    } catch (e) {
      throw _handleError(e, 'Failed to fetch students');
    }
  }

  @override
  Future<Student> getStudentDetails(int id) async {
    try {
      final dto = await _remoteDataSource.getStudentDetails(id);
      return dto.toEntity();
    } catch (e) {
      throw _handleError(e, 'Failed to fetch student details');
    }
  }

  @override
  Future<Student?> checkAadhaar(String aadhaarNumber) async {
    try {
      final dto = await _remoteDataSource.checkAadhaar(aadhaarNumber);
      return dto?.toEntity();
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 404) {
        return null;
      }
      throw _handleError(e, 'Aadhaar check failed');
    }
  }

  @override
  Future<Enrollment> enrollStudent({
    required Map<String, dynamic> studentData,
    required Map<String, dynamic> enrollmentData,
  }) async {
    try {
      final dto = await _remoteDataSource.enrollStudent(
        studentData: studentData,
        enrollmentData: enrollmentData,
      );
      return dto.toEntity();
    } catch (e) {
      throw _handleError(e, 'Enrollment failed');
    }
  }

  @override
  Future<void> uploadDocuments({
    required int studentId,
    required List<Map<String, dynamic>> documents,
  }) async {
    try {
      await _remoteDataSource.uploadDocuments(
        studentId: studentId,
        documents: documents,
      );
    } catch (e) {
      throw _handleError(e, 'Document upload failed');
    }
  }

  @override
  Future<void> toggleStudentLogin(int id, bool allow) async {
    try {
      await _remoteDataSource.toggleStudentLogin(id, allow);
    } catch (e) {
      throw _handleError(e, 'Failed to toggle student login');
    }
  }

  @override
  Future<void> deleteStudent(int id) async {
    try {
      await _remoteDataSource.deleteStudent(id);
    } catch (e) {
      throw _handleError(e, 'Failed to delete student');
    }
  }

  @override
  Future<List<Course>> getAvailableCourses() async {
    try {
      return await _remoteDataSource.getAvailableCourses();
    } catch (e) {
      throw _handleError(e, 'Failed to fetch courses');
    }
  }

  @override
  Future<List<dynamic>> getPaymentHistory(
    int studentId,
    int enrollmentId,
  ) async {
    try {
      return await _remoteDataSource.getPaymentHistory(studentId, enrollmentId);
    } catch (e) {
      throw _handleError(e, 'Failed to fetch payment history');
    }
  }

  AppException _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      return ServerException(ErrorHandler.handleError(e));
    }
    return ServerException(defaultMessage);
  }
}
