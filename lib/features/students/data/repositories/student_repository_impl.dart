import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/utils/error_handler.dart';
import '../../../../services/dio_client.dart';
import '../../../../services/logger_service.dart';
import '../../../courses/domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/entities/student.dart';
import '../../domain/repositories/student_repository.dart';

part 'student_repository_impl.g.dart';

class StudentRepositoryImpl implements StudentRepository {
  final Dio _dio;

  StudentRepositoryImpl(this._dio);

  @override
  Future<List<Student>> getStudents({
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) async {
    try {
      final response = await _dio.get('/internal/student/students', queryParameters: {
        if (query != null) 'search': query,
        if (fromDate != null) 'from_date': fromDate.toIso8601String().split('T')[0],
        if (toDate != null) 'to_date': toDate.toIso8601String().split('T')[0],
        'limit': limit ?? 25,
        'offset': offset ?? 0,
      });

      final paginated = PaginatedResponse<Student>.fromJson(
        response.data,
        (item) => Student.fromJson(item),
      );
      return paginated.data;
    } catch (e) {
      throw _handleError(e, 'Failed to fetch students');
    }
  }

  @override
  Future<Student> getStudentDetails(int id) async {
    try {
      final response = await _dio.get('/internal/student/students/$id');
      return Student.fromJson(response.data['data']);
    } catch (e) {
      throw _handleError(e, 'Failed to fetch student details');
    }
  }

  @override
  Future<Student?> checkAadhaar(String aadhaarNumber) async {
    try {
      // Try both spellings if one fails, or just use a common one
      // The user mentioned "aadhar" (one 'a') in their message
      final response = await _dio.post('/internal/student/check-aadhar', data: {
        'aadhar_number': aadhaarNumber,
        'aadhaar_number': aadhaarNumber, // Send both to be safe
      });
      
      if (response.data['success'] == true && response.data['data'] != null) {
        final data = response.data['data'];
        
        // If it's just an existence check response: {"exists": false}
        if (data is Map && data.containsKey('exists')) {
          if (data['exists'] == false) return null;
          
          // If exists is true, but no student data is provided, 
          // we might need another call or it might be in the same object
          if (!data.containsKey('student_id') && !data.containsKey('name')) {
            return null; // Can't construct a student object
          }
        }
        
        return Student.fromJson(data);
      }
      return null;
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 404) {
        return null;
      }
      // Log the error body if available for debugging
      if (e is DioException && e.response != null) {
        LoggerService.error('Aadhaar check failed with body: ${e.response?.data}');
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
      final response = await _dio.post('/internal/student/enroll', data: {
        'student': studentData,
        'enrollment': enrollmentData,
      });
      return Enrollment.fromJson(response.data['data']);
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
      final formData = FormData();
      for (var i = 0; i < documents.length; i++) {
        final doc = documents[i];
        formData.files.add(MapEntry(
          'documents[$i][file]',
          await MultipartFile.fromFile(doc['file_path']),
        ));
        formData.fields.add(MapEntry('documents[$i][type]', doc['type']));
      }

      await _dio.post('/internal/student/$studentId/documents', data: formData);
    } catch (e) {
      throw _handleError(e, 'Document upload failed');
    }
  }

  @override
  Future<void> toggleStudentLogin(int id, bool allow) async {
    try {
      await _dio.patch('/internal/student/students/$id/toggle-login', data: {
        'allow_login': allow,
      });
    } catch (e) {
      throw _handleError(e, 'Failed to toggle student login');
    }
  }

  @override
  Future<void> deleteStudent(int id) async {
    try {
      await _dio.delete('/internal/student/students/$id');
    } catch (e) {
      throw _handleError(e, 'Failed to delete student');
    }
  }

  @override
  Future<List<Course>> getAvailableCourses() async {
    try {
      final response = await _dio.get('/internal/courses');
      return (response.data['data'] as List)
          .map((item) => Course.fromJson(item))
          .toList();
    } catch (e) {
      throw _handleError(e, 'Failed to fetch courses');
    }
  }

  @override
  Future<List<dynamic>> getPaymentHistory(int studentId, int enrollmentId) async {
    try {
      final response = await _dio.get('/internal/student/$studentId/$enrollmentId/payments');
      return response.data['data'] as List;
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

@riverpod
StudentRepository studentRepository(StudentRepositoryRef ref) {
  return StudentRepositoryImpl(DioClient.instance);
}
