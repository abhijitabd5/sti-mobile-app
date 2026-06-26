import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/student.dart';

part 'student_dto.freezed.dart';
part 'student_dto.g.dart';

@freezed
class StudentDto with _$StudentDto {
  const factory StudentDto({
    @JsonKey(name: 'student_id') required int id,
    @JsonKey(name: 'student_code') String? studentCode,
    required String name,
    required String mobile,
    @JsonKey(name: 'aadhaar_number') String? aadhaarNumber,
    @JsonKey(name: 'father_name') String? fatherName,
    @JsonKey(name: 'mother_name') String? motherName,
    @JsonKey(name: 'date_of_birth') dynamic dob,
    String? gender,
    String? email,
    String? address,
    String? state,
    String? city,
    String? pincode,
    @JsonKey(name: 'login_enabled') @Default(false) bool allowLogin,
    @JsonKey(name: 'fee_status') String? feeStatus,
    @JsonKey(name: 'due_amount') String? dueAmount,
    @JsonKey(name: 'enrollment_id') int? enrollmentId,
    List<Map<String, dynamic>>? courses,
    @JsonKey(name: 'created_at') dynamic createdAt,
    @JsonKey(name: 'updated_at') dynamic updatedAt,
  }) = _StudentDto;

  factory StudentDto.fromJson(Map<String, dynamic> json) =>
      _$StudentDtoFromJson(json);
}

extension StudentDtoExtension on StudentDto {
  Student toEntity() {
    return Student(
      id: id,
      studentCode: studentCode,
      name: name,
      mobile: mobile,
      aadhaarNumber: aadhaarNumber,
      fatherName: fatherName,
      motherName: motherName,
      dob: dob,
      gender: gender,
      email: email,
      address: address,
      state: state,
      city: city,
      pincode: pincode,
      allowLogin: allowLogin,
      feeStatus: feeStatus,
      dueAmount: dueAmount,
      enrollmentId: enrollmentId,
      courses: courses,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
