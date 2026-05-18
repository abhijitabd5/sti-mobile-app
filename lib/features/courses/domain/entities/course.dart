import 'package:freezed_annotation/freezed_annotation.dart';

part 'course.freezed.dart';
part 'course.g.dart';

@freezed
class Course with _$Course {
  const Course._();

  const factory Course({
    @JsonKey(name: 'course_id') required int id,
    @JsonKey(name: 'title') required String name,
    @Default('') String description,
    @JsonKey(name: 'base_fee') dynamic baseFee,
    @JsonKey(name: 'discount_percentage') @Default(0) dynamic discountPercentage,
    @JsonKey(name: 'hostel_fee') @Default(0) dynamic hostelFee,
    @JsonKey(name: 'mess_fee') @Default(0) dynamic messFee,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') dynamic createdAt,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) {
    // Handle both 'id' and 'course_id'
    final map = Map<String, dynamic>.from(json);
    if (!map.containsKey('course_id') && map.containsKey('id')) {
      map['course_id'] = map['id'];
    }
    // Handle both 'name' and 'title'
    if (!map.containsKey('title') && map.containsKey('name')) {
      map['title'] = map['name'];
    }
    return _$CourseFromJson(map);
  }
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
