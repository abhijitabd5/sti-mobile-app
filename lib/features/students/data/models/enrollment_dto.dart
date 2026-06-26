import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/enrollment.dart';
import '../../../courses/domain/entities/course.dart';

part 'enrollment_dto.freezed.dart';
part 'enrollment_dto.g.dart';

@freezed
class EnrollmentDto with _$EnrollmentDto {
  const factory EnrollmentDto({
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
  }) = _EnrollmentDto;

  factory EnrollmentDto.fromJson(Map<String, dynamic> json) =>
      _$EnrollmentDtoFromJson(json);
}

extension EnrollmentDtoExtension on EnrollmentDto {
  Enrollment toEntity() {
    return Enrollment(
      id: id,
      studentInternalId: studentInternalId,
      courseId: courseId,
      status: status,
      enrollmentDate: enrollmentDate,
      totalFee: totalFee,
      paidAmount: paidAmount,
      dueAmount: dueAmount,
      extraDiscount: extraDiscount,
      hostelOpted: hostelOpted,
      messOpted: messOpted,
      remarks: remarks,
      course: course,
      createdAt: createdAt,
    );
  }
}
