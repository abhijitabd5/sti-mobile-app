// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentDtoImpl _$$StudentDtoImplFromJson(Map<String, dynamic> json) =>
    _$StudentDtoImpl(
      id: (json['student_id'] as num).toInt(),
      studentCode: json['student_code'] as String?,
      name: json['name'] as String,
      mobile: json['mobile'] as String,
      aadhaarNumber: json['aadhaar_number'] as String?,
      fatherName: json['father_name'] as String?,
      motherName: json['mother_name'] as String?,
      dob: json['date_of_birth'],
      gender: json['gender'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      pincode: json['pincode'] as String?,
      allowLogin: json['login_enabled'] as bool? ?? false,
      feeStatus: json['fee_status'] as String?,
      dueAmount: json['due_amount'] as String?,
      enrollmentId: (json['enrollment_id'] as num?)?.toInt(),
      courses: (json['courses'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );

Map<String, dynamic> _$$StudentDtoImplToJson(_$StudentDtoImpl instance) =>
    <String, dynamic>{
      'student_id': instance.id,
      'student_code': instance.studentCode,
      'name': instance.name,
      'mobile': instance.mobile,
      'aadhaar_number': instance.aadhaarNumber,
      'father_name': instance.fatherName,
      'mother_name': instance.motherName,
      'date_of_birth': instance.dob,
      'gender': instance.gender,
      'email': instance.email,
      'address': instance.address,
      'state': instance.state,
      'city': instance.city,
      'pincode': instance.pincode,
      'login_enabled': instance.allowLogin,
      'fee_status': instance.feeStatus,
      'due_amount': instance.dueAmount,
      'enrollment_id': instance.enrollmentId,
      'courses': instance.courses,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
