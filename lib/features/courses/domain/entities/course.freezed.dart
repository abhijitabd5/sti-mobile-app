// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Course _$CourseFromJson(Map<String, dynamic> json) {
  return _Course.fromJson(json);
}

/// @nodoc
mixin _$Course {
  @JsonKey(name: 'course_id', readValue: _readId)
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title', readValue: _readTitle)
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_fee')
  dynamic get baseFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'discount_percentage')
  dynamic get discountPercentage => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostel_fee')
  dynamic get hostelFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'mess_fee')
  dynamic get messFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  dynamic get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Course to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseCopyWith<Course> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseCopyWith<$Res> {
  factory $CourseCopyWith(Course value, $Res Function(Course) then) =
      _$CourseCopyWithImpl<$Res, Course>;
  @useResult
  $Res call({
    @JsonKey(name: 'course_id', readValue: _readId) int id,
    @JsonKey(name: 'title', readValue: _readTitle) String name,
    String description,
    @JsonKey(name: 'base_fee') dynamic baseFee,
    @JsonKey(name: 'discount_percentage') dynamic discountPercentage,
    @JsonKey(name: 'hostel_fee') dynamic hostelFee,
    @JsonKey(name: 'mess_fee') dynamic messFee,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });
}

/// @nodoc
class _$CourseCopyWithImpl<$Res, $Val extends Course>
    implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? baseFee = freezed,
    Object? discountPercentage = freezed,
    Object? hostelFee = freezed,
    Object? messFee = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            baseFee: freezed == baseFee
                ? _value.baseFee
                : baseFee // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            discountPercentage: freezed == discountPercentage
                ? _value.discountPercentage
                : discountPercentage // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            hostelFee: freezed == hostelFee
                ? _value.hostelFee
                : hostelFee // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            messFee: freezed == messFee
                ? _value.messFee
                : messFee // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CourseImplCopyWith<$Res> implements $CourseCopyWith<$Res> {
  factory _$$CourseImplCopyWith(
    _$CourseImpl value,
    $Res Function(_$CourseImpl) then,
  ) = __$$CourseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'course_id', readValue: _readId) int id,
    @JsonKey(name: 'title', readValue: _readTitle) String name,
    String description,
    @JsonKey(name: 'base_fee') dynamic baseFee,
    @JsonKey(name: 'discount_percentage') dynamic discountPercentage,
    @JsonKey(name: 'hostel_fee') dynamic hostelFee,
    @JsonKey(name: 'mess_fee') dynamic messFee,
    @JsonKey(name: 'is_active') bool isActive,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });
}

/// @nodoc
class __$$CourseImplCopyWithImpl<$Res>
    extends _$CourseCopyWithImpl<$Res, _$CourseImpl>
    implements _$$CourseImplCopyWith<$Res> {
  __$$CourseImplCopyWithImpl(
    _$CourseImpl _value,
    $Res Function(_$CourseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? baseFee = freezed,
    Object? discountPercentage = freezed,
    Object? hostelFee = freezed,
    Object? messFee = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$CourseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        baseFee: freezed == baseFee
            ? _value.baseFee
            : baseFee // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        discountPercentage: freezed == discountPercentage
            ? _value.discountPercentage
            : discountPercentage // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        hostelFee: freezed == hostelFee
            ? _value.hostelFee
            : hostelFee // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        messFee: freezed == messFee
            ? _value.messFee
            : messFee // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseImpl extends _Course {
  const _$CourseImpl({
    @JsonKey(name: 'course_id', readValue: _readId) required this.id,
    @JsonKey(name: 'title', readValue: _readTitle) required this.name,
    this.description = '',
    @JsonKey(name: 'base_fee') this.baseFee,
    @JsonKey(name: 'discount_percentage') this.discountPercentage = 0,
    @JsonKey(name: 'hostel_fee') this.hostelFee = 0,
    @JsonKey(name: 'mess_fee') this.messFee = 0,
    @JsonKey(name: 'is_active') this.isActive = true,
    @JsonKey(name: 'created_at') this.createdAt,
  }) : super._();

  factory _$CourseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseImplFromJson(json);

  @override
  @JsonKey(name: 'course_id', readValue: _readId)
  final int id;
  @override
  @JsonKey(name: 'title', readValue: _readTitle)
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey(name: 'base_fee')
  final dynamic baseFee;
  @override
  @JsonKey(name: 'discount_percentage')
  final dynamic discountPercentage;
  @override
  @JsonKey(name: 'hostel_fee')
  final dynamic hostelFee;
  @override
  @JsonKey(name: 'mess_fee')
  final dynamic messFee;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'created_at')
  final dynamic createdAt;

  @override
  String toString() {
    return 'Course(id: $id, name: $name, description: $description, baseFee: $baseFee, discountPercentage: $discountPercentage, hostelFee: $hostelFee, messFee: $messFee, isActive: $isActive, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other.baseFee, baseFee) &&
            const DeepCollectionEquality().equals(
              other.discountPercentage,
              discountPercentage,
            ) &&
            const DeepCollectionEquality().equals(other.hostelFee, hostelFee) &&
            const DeepCollectionEquality().equals(other.messFee, messFee) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            const DeepCollectionEquality().equals(other.createdAt, createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    const DeepCollectionEquality().hash(baseFee),
    const DeepCollectionEquality().hash(discountPercentage),
    const DeepCollectionEquality().hash(hostelFee),
    const DeepCollectionEquality().hash(messFee),
    isActive,
    const DeepCollectionEquality().hash(createdAt),
  );

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      __$$CourseImplCopyWithImpl<_$CourseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseImplToJson(this);
  }
}

abstract class _Course extends Course {
  const factory _Course({
    @JsonKey(name: 'course_id', readValue: _readId) required final int id,
    @JsonKey(name: 'title', readValue: _readTitle) required final String name,
    final String description,
    @JsonKey(name: 'base_fee') final dynamic baseFee,
    @JsonKey(name: 'discount_percentage') final dynamic discountPercentage,
    @JsonKey(name: 'hostel_fee') final dynamic hostelFee,
    @JsonKey(name: 'mess_fee') final dynamic messFee,
    @JsonKey(name: 'is_active') final bool isActive,
    @JsonKey(name: 'created_at') final dynamic createdAt,
  }) = _$CourseImpl;
  const _Course._() : super._();

  factory _Course.fromJson(Map<String, dynamic> json) = _$CourseImpl.fromJson;

  @override
  @JsonKey(name: 'course_id', readValue: _readId)
  int get id;
  @override
  @JsonKey(name: 'title', readValue: _readTitle)
  String get name;
  @override
  String get description;
  @override
  @JsonKey(name: 'base_fee')
  dynamic get baseFee;
  @override
  @JsonKey(name: 'discount_percentage')
  dynamic get discountPercentage;
  @override
  @JsonKey(name: 'hostel_fee')
  dynamic get hostelFee;
  @override
  @JsonKey(name: 'mess_fee')
  dynamic get messFee;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'created_at')
  dynamic get createdAt;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
