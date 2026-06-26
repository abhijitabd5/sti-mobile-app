import 'package:freezed_annotation/freezed_annotation.dart';

part 'course.freezed.dart';
part 'course.g.dart';

Object? _readId(Map json, String key) => json['course_id'] ?? json['id'];
Object? _readTitle(Map json, String key) => json['title'] ?? json['name'];

@freezed
class Course with _$Course {
  const Course._();

  const factory Course({
    @JsonKey(name: 'course_id', readValue: _readId) required int id,
    @JsonKey(name: 'title', readValue: _readTitle) required String name,
    @Default('') String description,
    @JsonKey(name: 'base_fee') dynamic baseFee,
    @JsonKey(name: 'discount_percentage') @Default(0) dynamic discountPercentage,
    @JsonKey(name: 'hostel_fee') @Default(0) dynamic hostelFee,
    @JsonKey(name: 'mess_fee') @Default(0) dynamic messFee,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') dynamic createdAt,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);
}

extension CourseExtension on Course {
  double get fee => _toDouble(baseFee);
  double get discountAmount => fee * (_toDouble(discountPercentage) / 100);
  double get hostel => _toDouble(hostelFee);
  double get mess => _toDouble(messFee);

  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}
