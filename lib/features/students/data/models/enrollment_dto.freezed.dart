// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrollment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EnrollmentDto _$EnrollmentDtoFromJson(Map<String, dynamic> json) {
  return _EnrollmentDto.fromJson(json);
}

/// @nodoc
mixin _$EnrollmentDto {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'student_id')
  int get studentInternalId => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_id')
  int get courseId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'enrollment_date')
  dynamic get enrollmentDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_fee')
  dynamic get totalFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'paid_amount')
  dynamic get paidAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'due_amount')
  dynamic get dueAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'extra_discount')
  dynamic get extraDiscount => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostel_opted')
  bool get hostelOpted => throw _privateConstructorUsedError;
  @JsonKey(name: 'mess_opted')
  bool get messOpted => throw _privateConstructorUsedError;
  String? get remarks => throw _privateConstructorUsedError;
  @JsonKey(includeToJson: false)
  Course? get course => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  dynamic get createdAt => throw _privateConstructorUsedError;

  /// Serializes this EnrollmentDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnrollmentDtoCopyWith<EnrollmentDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnrollmentDtoCopyWith<$Res> {
  factory $EnrollmentDtoCopyWith(
    EnrollmentDto value,
    $Res Function(EnrollmentDto) then,
  ) = _$EnrollmentDtoCopyWithImpl<$Res, EnrollmentDto>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'student_id') int studentInternalId,
    @JsonKey(name: 'course_id') int courseId,
    String status,
    @JsonKey(name: 'enrollment_date') dynamic enrollmentDate,
    @JsonKey(name: 'total_fee') dynamic totalFee,
    @JsonKey(name: 'paid_amount') dynamic paidAmount,
    @JsonKey(name: 'due_amount') dynamic dueAmount,
    @JsonKey(name: 'extra_discount') dynamic extraDiscount,
    @JsonKey(name: 'hostel_opted') bool hostelOpted,
    @JsonKey(name: 'mess_opted') bool messOpted,
    String? remarks,
    @JsonKey(includeToJson: false) Course? course,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });

  $CourseCopyWith<$Res>? get course;
}

/// @nodoc
class _$EnrollmentDtoCopyWithImpl<$Res, $Val extends EnrollmentDto>
    implements $EnrollmentDtoCopyWith<$Res> {
  _$EnrollmentDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentInternalId = null,
    Object? courseId = null,
    Object? status = null,
    Object? enrollmentDate = freezed,
    Object? totalFee = freezed,
    Object? paidAmount = freezed,
    Object? dueAmount = freezed,
    Object? extraDiscount = freezed,
    Object? hostelOpted = null,
    Object? messOpted = null,
    Object? remarks = freezed,
    Object? course = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            studentInternalId: null == studentInternalId
                ? _value.studentInternalId
                : studentInternalId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            enrollmentDate: freezed == enrollmentDate
                ? _value.enrollmentDate
                : enrollmentDate // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            totalFee: freezed == totalFee
                ? _value.totalFee
                : totalFee // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            paidAmount: freezed == paidAmount
                ? _value.paidAmount
                : paidAmount // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            dueAmount: freezed == dueAmount
                ? _value.dueAmount
                : dueAmount // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            extraDiscount: freezed == extraDiscount
                ? _value.extraDiscount
                : extraDiscount // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            hostelOpted: null == hostelOpted
                ? _value.hostelOpted
                : hostelOpted // ignore: cast_nullable_to_non_nullable
                      as bool,
            messOpted: null == messOpted
                ? _value.messOpted
                : messOpted // ignore: cast_nullable_to_non_nullable
                      as bool,
            remarks: freezed == remarks
                ? _value.remarks
                : remarks // ignore: cast_nullable_to_non_nullable
                      as String?,
            course: freezed == course
                ? _value.course
                : course // ignore: cast_nullable_to_non_nullable
                      as Course?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourseCopyWith<$Res>? get course {
    if (_value.course == null) {
      return null;
    }

    return $CourseCopyWith<$Res>(_value.course!, (value) {
      return _then(_value.copyWith(course: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EnrollmentDtoImplCopyWith<$Res>
    implements $EnrollmentDtoCopyWith<$Res> {
  factory _$$EnrollmentDtoImplCopyWith(
    _$EnrollmentDtoImpl value,
    $Res Function(_$EnrollmentDtoImpl) then,
  ) = __$$EnrollmentDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'student_id') int studentInternalId,
    @JsonKey(name: 'course_id') int courseId,
    String status,
    @JsonKey(name: 'enrollment_date') dynamic enrollmentDate,
    @JsonKey(name: 'total_fee') dynamic totalFee,
    @JsonKey(name: 'paid_amount') dynamic paidAmount,
    @JsonKey(name: 'due_amount') dynamic dueAmount,
    @JsonKey(name: 'extra_discount') dynamic extraDiscount,
    @JsonKey(name: 'hostel_opted') bool hostelOpted,
    @JsonKey(name: 'mess_opted') bool messOpted,
    String? remarks,
    @JsonKey(includeToJson: false) Course? course,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });

  @override
  $CourseCopyWith<$Res>? get course;
}

/// @nodoc
class __$$EnrollmentDtoImplCopyWithImpl<$Res>
    extends _$EnrollmentDtoCopyWithImpl<$Res, _$EnrollmentDtoImpl>
    implements _$$EnrollmentDtoImplCopyWith<$Res> {
  __$$EnrollmentDtoImplCopyWithImpl(
    _$EnrollmentDtoImpl _value,
    $Res Function(_$EnrollmentDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentInternalId = null,
    Object? courseId = null,
    Object? status = null,
    Object? enrollmentDate = freezed,
    Object? totalFee = freezed,
    Object? paidAmount = freezed,
    Object? dueAmount = freezed,
    Object? extraDiscount = freezed,
    Object? hostelOpted = null,
    Object? messOpted = null,
    Object? remarks = freezed,
    Object? course = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$EnrollmentDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        studentInternalId: null == studentInternalId
            ? _value.studentInternalId
            : studentInternalId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        enrollmentDate: freezed == enrollmentDate
            ? _value.enrollmentDate
            : enrollmentDate // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        totalFee: freezed == totalFee
            ? _value.totalFee
            : totalFee // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        paidAmount: freezed == paidAmount
            ? _value.paidAmount
            : paidAmount // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        dueAmount: freezed == dueAmount
            ? _value.dueAmount
            : dueAmount // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        extraDiscount: freezed == extraDiscount
            ? _value.extraDiscount
            : extraDiscount // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        hostelOpted: null == hostelOpted
            ? _value.hostelOpted
            : hostelOpted // ignore: cast_nullable_to_non_nullable
                  as bool,
        messOpted: null == messOpted
            ? _value.messOpted
            : messOpted // ignore: cast_nullable_to_non_nullable
                  as bool,
        remarks: freezed == remarks
            ? _value.remarks
            : remarks // ignore: cast_nullable_to_non_nullable
                  as String?,
        course: freezed == course
            ? _value.course
            : course // ignore: cast_nullable_to_non_nullable
                  as Course?,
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
class _$EnrollmentDtoImpl implements _EnrollmentDto {
  const _$EnrollmentDtoImpl({
    required this.id,
    @JsonKey(name: 'student_id') required this.studentInternalId,
    @JsonKey(name: 'course_id') required this.courseId,
    required this.status,
    @JsonKey(name: 'enrollment_date') this.enrollmentDate,
    @JsonKey(name: 'total_fee') this.totalFee,
    @JsonKey(name: 'paid_amount') this.paidAmount = 0,
    @JsonKey(name: 'due_amount') this.dueAmount,
    @JsonKey(name: 'extra_discount') this.extraDiscount = 0,
    @JsonKey(name: 'hostel_opted') this.hostelOpted = false,
    @JsonKey(name: 'mess_opted') this.messOpted = false,
    this.remarks,
    @JsonKey(includeToJson: false) this.course,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$EnrollmentDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnrollmentDtoImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'student_id')
  final int studentInternalId;
  @override
  @JsonKey(name: 'course_id')
  final int courseId;
  @override
  final String status;
  @override
  @JsonKey(name: 'enrollment_date')
  final dynamic enrollmentDate;
  @override
  @JsonKey(name: 'total_fee')
  final dynamic totalFee;
  @override
  @JsonKey(name: 'paid_amount')
  final dynamic paidAmount;
  @override
  @JsonKey(name: 'due_amount')
  final dynamic dueAmount;
  @override
  @JsonKey(name: 'extra_discount')
  final dynamic extraDiscount;
  @override
  @JsonKey(name: 'hostel_opted')
  final bool hostelOpted;
  @override
  @JsonKey(name: 'mess_opted')
  final bool messOpted;
  @override
  final String? remarks;
  @override
  @JsonKey(includeToJson: false)
  final Course? course;
  @override
  @JsonKey(name: 'created_at')
  final dynamic createdAt;

  @override
  String toString() {
    return 'EnrollmentDto(id: $id, studentInternalId: $studentInternalId, courseId: $courseId, status: $status, enrollmentDate: $enrollmentDate, totalFee: $totalFee, paidAmount: $paidAmount, dueAmount: $dueAmount, extraDiscount: $extraDiscount, hostelOpted: $hostelOpted, messOpted: $messOpted, remarks: $remarks, course: $course, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnrollmentDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentInternalId, studentInternalId) ||
                other.studentInternalId == studentInternalId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other.enrollmentDate,
              enrollmentDate,
            ) &&
            const DeepCollectionEquality().equals(other.totalFee, totalFee) &&
            const DeepCollectionEquality().equals(
              other.paidAmount,
              paidAmount,
            ) &&
            const DeepCollectionEquality().equals(other.dueAmount, dueAmount) &&
            const DeepCollectionEquality().equals(
              other.extraDiscount,
              extraDiscount,
            ) &&
            (identical(other.hostelOpted, hostelOpted) ||
                other.hostelOpted == hostelOpted) &&
            (identical(other.messOpted, messOpted) ||
                other.messOpted == messOpted) &&
            (identical(other.remarks, remarks) || other.remarks == remarks) &&
            (identical(other.course, course) || other.course == course) &&
            const DeepCollectionEquality().equals(other.createdAt, createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    studentInternalId,
    courseId,
    status,
    const DeepCollectionEquality().hash(enrollmentDate),
    const DeepCollectionEquality().hash(totalFee),
    const DeepCollectionEquality().hash(paidAmount),
    const DeepCollectionEquality().hash(dueAmount),
    const DeepCollectionEquality().hash(extraDiscount),
    hostelOpted,
    messOpted,
    remarks,
    course,
    const DeepCollectionEquality().hash(createdAt),
  );

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnrollmentDtoImplCopyWith<_$EnrollmentDtoImpl> get copyWith =>
      __$$EnrollmentDtoImplCopyWithImpl<_$EnrollmentDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnrollmentDtoImplToJson(this);
  }
}

abstract class _EnrollmentDto implements EnrollmentDto {
  const factory _EnrollmentDto({
    required final int id,
    @JsonKey(name: 'student_id') required final int studentInternalId,
    @JsonKey(name: 'course_id') required final int courseId,
    required final String status,
    @JsonKey(name: 'enrollment_date') final dynamic enrollmentDate,
    @JsonKey(name: 'total_fee') final dynamic totalFee,
    @JsonKey(name: 'paid_amount') final dynamic paidAmount,
    @JsonKey(name: 'due_amount') final dynamic dueAmount,
    @JsonKey(name: 'extra_discount') final dynamic extraDiscount,
    @JsonKey(name: 'hostel_opted') final bool hostelOpted,
    @JsonKey(name: 'mess_opted') final bool messOpted,
    final String? remarks,
    @JsonKey(includeToJson: false) final Course? course,
    @JsonKey(name: 'created_at') final dynamic createdAt,
  }) = _$EnrollmentDtoImpl;

  factory _EnrollmentDto.fromJson(Map<String, dynamic> json) =
      _$EnrollmentDtoImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'student_id')
  int get studentInternalId;
  @override
  @JsonKey(name: 'course_id')
  int get courseId;
  @override
  String get status;
  @override
  @JsonKey(name: 'enrollment_date')
  dynamic get enrollmentDate;
  @override
  @JsonKey(name: 'total_fee')
  dynamic get totalFee;
  @override
  @JsonKey(name: 'paid_amount')
  dynamic get paidAmount;
  @override
  @JsonKey(name: 'due_amount')
  dynamic get dueAmount;
  @override
  @JsonKey(name: 'extra_discount')
  dynamic get extraDiscount;
  @override
  @JsonKey(name: 'hostel_opted')
  bool get hostelOpted;
  @override
  @JsonKey(name: 'mess_opted')
  bool get messOpted;
  @override
  String? get remarks;
  @override
  @JsonKey(includeToJson: false)
  Course? get course;
  @override
  @JsonKey(name: 'created_at')
  dynamic get createdAt;

  /// Create a copy of EnrollmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnrollmentDtoImplCopyWith<_$EnrollmentDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
