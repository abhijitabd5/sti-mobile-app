// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrollment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnrollmentDtoImpl _$$EnrollmentDtoImplFromJson(Map<String, dynamic> json) =>
    _$EnrollmentDtoImpl(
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

Map<String, dynamic> _$$EnrollmentDtoImplToJson(_$EnrollmentDtoImpl instance) =>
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
