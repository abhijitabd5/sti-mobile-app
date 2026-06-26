import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'student.freezed.dart';
part 'student.g.dart';

@freezed
class Student with _$Student {
  const Student._();

  const factory Student({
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
  }) = _Student;

  factory Student.fromJson(Map<String, dynamic> json) =>
      _$StudentFromJson(json);
}

extension StudentExtension on Student {
  String get studentId => studentCode ?? id.toString();

  DateTime? get createdDateTime {
    if (createdAt == null) return null;
    if (createdAt is DateTime) return createdAt;
    try {
      return DateFormat('dd MMM yyyy HH:mm').parse(createdAt.toString());
    } catch (e) {
      try {
        return DateTime.parse(createdAt.toString());
      } catch (_) {
        return null;
      }
    }
  }
}
