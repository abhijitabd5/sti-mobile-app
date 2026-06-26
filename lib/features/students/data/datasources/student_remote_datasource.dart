import 'package:dio/dio.dart';
import '../../../../services/dio_client.dart';
import '../../../courses/domain/entities/course.dart';
import '../models/student_dto.dart';
import '../models/enrollment_dto.dart';

abstract class StudentRemoteDataSource {
  Future<PaginatedResponse<StudentDto>> getStudents({
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  });

  Future<StudentDto> getStudentDetails(int id);

  Future<StudentDto?> checkAadhaar(String aadhaarNumber);

  Future<EnrollmentDto> enrollStudent({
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

class StudentRemoteDataSourceImpl implements StudentRemoteDataSource {
  final Dio _dio;

  StudentRemoteDataSourceImpl(this._dio);

  @override
  Future<PaginatedResponse<StudentDto>> getStudents({
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) async {
    final response = await _dio.get(
      '/internal/student/students',
      queryParameters: {
        if (query != null) 'search': query,
        if (fromDate != null)
          'from_date': fromDate.toIso8601String().split('T')[0],
        if (toDate != null) 'to_date': toDate.toIso8601String().split('T')[0],
        'limit': limit ?? 25,
        'offset': offset ?? 0,
      },
    );

    return PaginatedResponse<StudentDto>.fromJson(
      response.data,
      (item) => StudentDto.fromJson(item),
    );
  }

  @override
  Future<StudentDto> getStudentDetails(int id) async {
    final response = await _dio.get('/internal/student/students/$id');
    return StudentDto.fromJson(response.data['data']);
  }

  @override
  Future<StudentDto?> checkAadhaar(String aadhaarNumber) async {
    final response = await _dio.post(
      '/internal/student/check-aadhar',
      data: {'aadhar_number': aadhaarNumber, 'aadhaar_number': aadhaarNumber},
    );

    if (response.data['success'] == true && response.data['data'] != null) {
      final data = response.data['data'];
      if (data is Map && data.containsKey('exists')) {
        if (data['exists'] == false) return null;
        if (!data.containsKey('student_id') && !data.containsKey('name')) {
          return null;
        }
      }
      return StudentDto.fromJson(data);
    }
    return null;
  }

  @override
  Future<EnrollmentDto> enrollStudent({
    required Map<String, dynamic> studentData,
    required Map<String, dynamic> enrollmentData,
  }) async {
    final response = await _dio.post(
      '/internal/student/enroll',
      data: {'student': studentData, 'enrollment': enrollmentData},
    );
    return EnrollmentDto.fromJson(response.data['data']);
  }

  @override
  Future<void> uploadDocuments({
    required int studentId,
    required List<Map<String, dynamic>> documents,
  }) async {
    final formData = FormData();
    for (var i = 0; i < documents.length; i++) {
      final doc = documents[i];
      formData.files.add(
        MapEntry(
          'documents[$i][file]',
          await MultipartFile.fromFile(doc['file_path']),
        ),
      );
      formData.fields.add(MapEntry('documents[$i][type]', doc['type']));
    }

    await _dio.post('/internal/student/$studentId/documents', data: formData);
  }

  @override
  Future<void> toggleStudentLogin(int id, bool allow) async {
    await _dio.patch(
      '/internal/student/students/$id/toggle-login',
      data: {'allow_login': allow},
    );
  }

  @override
  Future<void> deleteStudent(int id) async {
    await _dio.delete('/internal/student/students/$id');
  }

  @override
  Future<List<Course>> getAvailableCourses() async {
    final response = await _dio.get('/internal/courses');
    return (response.data['data'] as List)
        .map((item) => Course.fromJson(item))
        .toList();
  }

  @override
  Future<List<dynamic>> getPaymentHistory(
    int studentId,
    int enrollmentId,
  ) async {
    final response = await _dio.get(
      '/internal/student/$studentId/$enrollmentId/payments',
    );
    return response.data['data'] as List;
  }
}
