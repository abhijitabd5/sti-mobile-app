// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrollment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnrollmentImpl _$$EnrollmentImplFromJson(Map<String, dynamic> json) =>
    _$EnrollmentImpl(
      id: (json['id'] as num).toInt(),
      studentInternalId: (json['student_id'] as num).toInt(),
      courseId: (json['course_id'] as num).toInt(),
      status: json['status'] as String,
      enrollmentDate: json['enrollment_date'],
      totalFee: json['total_fee'],
      paidAmount: json['paid_amount'] ?? 0,
      dueAmount: json['due_amount'],
      extraDiscount: json['extra_discount'] ?? 0,
      hostelOpted: json['hostel_opted'] as bool? ?? false,
      messOpted: json['mess_opted'] as bool? ?? false,
      remarks: json['remarks'] as String?,
      course: json['course'] == null
          ? null
          : Course.fromJson(json['course'] as Map<String, dynamic>),
      createdAt: json['created_at'],
    );

Map<String, dynamic> _$$EnrollmentImplToJson(_$EnrollmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student_id': instance.studentInternalId,
      'course_id': instance.courseId,
      'status': instance.status,
      'enrollment_date': instance.enrollmentDate,
      'total_fee': instance.totalFee,
      'paid_amount': instance.paidAmount,
      'due_amount': instance.dueAmount,
      'extra_discount': instance.extraDiscount,
      'hostel_opted': instance.hostelOpted,
      'mess_opted': instance.messOpted,
      'remarks': instance.remarks,
      'created_at': instance.createdAt,
    };

_$StudentDocumentImpl _$$StudentDocumentImplFromJson(
  Map<String, dynamic> json,
) => _$StudentDocumentImpl(
  id: (json['id'] as num).toInt(),
  studentId: (json['student_id'] as num).toInt(),
  type: json['document_type'] as String,
  filePath: json['file_path'] as String,
  isVerified: json['is_verified'] as bool? ?? false,
  createdAt: json['created_at'],
);

Map<String, dynamic> _$$StudentDocumentImplToJson(
  _$StudentDocumentImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'student_id': instance.studentId,
  'document_type': instance.type,
  'file_path': instance.filePath,
  'is_verified': instance.isVerified,
  'created_at': instance.createdAt,
};
