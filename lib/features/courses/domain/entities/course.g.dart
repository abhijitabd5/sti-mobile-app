// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseImpl _$$CourseImplFromJson(Map<String, dynamic> json) => _$CourseImpl(
  id: (_readId(json, 'course_id') as num).toInt(),
  name: _readTitle(json, 'title') as String,
  description: json['description'] as String? ?? '',
  baseFee: json['base_fee'],
  discountPercentage: json['discount_percentage'] ?? 0,
  hostelFee: json['hostel_fee'] ?? 0,
  messFee: json['mess_fee'] ?? 0,
  isActive: json['is_active'] as bool? ?? true,
  createdAt: json['created_at'],
);

Map<String, dynamic> _$$CourseImplToJson(_$CourseImpl instance) =>
    <String, dynamic>{
      'course_id': instance.id,
      'title': instance.name,
      'description': instance.description,
      'base_fee': instance.baseFee,
      'discount_percentage': instance.discountPercentage,
      'hostel_fee': instance.hostelFee,
      'mess_fee': instance.messFee,
      'is_active': instance.isActive,
      'created_at': instance.createdAt,
    };
