import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../courses/domain/entities/course.dart';

part 'enrollment.freezed.dart';
part 'enrollment.g.dart';

@freezed
class Enrollment with _$Enrollment {
  const Enrollment._();

  const factory Enrollment({
    required int id,
    @JsonKey(name: 'student_id') required int studentInternalId,
    @JsonKey(name: 'course_id') required int courseId,
    required String status,
    @JsonKey(name: 'enrollment_date') dynamic enrollmentDate,
    @JsonKey(name: 'total_fee') dynamic totalFee,
    @JsonKey(name: 'paid_amount') @Default(0) dynamic paidAmount,
    @JsonKey(name: 'due_amount') dynamic dueAmount,
    @JsonKey(name: 'extra_discount') @Default(0) dynamic extraDiscount,
    @JsonKey(name: 'hostel_opted') @Default(false) bool hostelOpted,
    @JsonKey(name: 'mess_opted') @Default(false) bool messOpted,
    String? remarks,
    @JsonKey(includeToJson: false) Course? course,
    @JsonKey(name: 'created_at') dynamic createdAt,
  }) = _Enrollment;

  factory Enrollment.fromJson(Map<String, dynamic> json) =>
      _$EnrollmentFromJson(json);
}

@freezed
class StudentDocument with _$StudentDocument {
  const factory StudentDocument({
    required int id,
    @JsonKey(name: 'student_id') required int studentId,
    @JsonKey(name: 'document_type') required String type,
    @JsonKey(name: 'file_path') required String filePath,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'created_at') dynamic createdAt,
  }) = _StudentDocument;

  factory StudentDocument.fromJson(Map<String, dynamic> json) =>
      _$StudentDocumentFromJson(json);
}
