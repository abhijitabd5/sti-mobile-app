// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudentDto _$StudentDtoFromJson(Map<String, dynamic> json) {
  return _StudentDto.fromJson(json);
}

/// @nodoc
mixin _$StudentDto {
  @JsonKey(name: 'student_id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'student_code')
  String? get studentCode => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get mobile => throw _privateConstructorUsedError;
  @JsonKey(name: 'aadhaar_number')
  String? get aadhaarNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'father_name')
  String? get fatherName => throw _privateConstructorUsedError;
  @JsonKey(name: 'mother_name')
  String? get motherName => throw _privateConstructorUsedError;
  @JsonKey(name: 'date_of_birth')
  dynamic get dob => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get pincode => throw _privateConstructorUsedError;
  @JsonKey(name: 'login_enabled')
  bool get allowLogin => throw _privateConstructorUsedError;
  @JsonKey(name: 'fee_status')
  String? get feeStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'due_amount')
  String? get dueAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'enrollment_id')
  int? get enrollmentId => throw _privateConstructorUsedError;
  List<Map<String, dynamic>>? get courses => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  dynamic get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  dynamic get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this StudentDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentDtoCopyWith<StudentDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentDtoCopyWith<$Res> {
  factory $StudentDtoCopyWith(
    StudentDto value,
    $Res Function(StudentDto) then,
  ) = _$StudentDtoCopyWithImpl<$Res, StudentDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'student_id') int id,
    @JsonKey(name: 'student_code') String? studentCode,
    String name,
    String mobile,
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
    @JsonKey(name: 'login_enabled') bool allowLogin,
    @JsonKey(name: 'fee_status') String? feeStatus,
    @JsonKey(name: 'due_amount') String? dueAmount,
    @JsonKey(name: 'enrollment_id') int? enrollmentId,
    List<Map<String, dynamic>>? courses,
    @JsonKey(name: 'created_at') dynamic createdAt,
    @JsonKey(name: 'updated_at') dynamic updatedAt,
  });
}

/// @nodoc
class _$StudentDtoCopyWithImpl<$Res, $Val extends StudentDto>
    implements $StudentDtoCopyWith<$Res> {
  _$StudentDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentCode = freezed,
    Object? name = null,
    Object? mobile = null,
    Object? aadhaarNumber = freezed,
    Object? fatherName = freezed,
    Object? motherName = freezed,
    Object? dob = freezed,
    Object? gender = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? state = freezed,
    Object? city = freezed,
    Object? pincode = freezed,
    Object? allowLogin = null,
    Object? feeStatus = freezed,
    Object? dueAmount = freezed,
    Object? enrollmentId = freezed,
    Object? courses = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            studentCode: freezed == studentCode
                ? _value.studentCode
                : studentCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            mobile: null == mobile
                ? _value.mobile
                : mobile // ignore: cast_nullable_to_non_nullable
                      as String,
            aadhaarNumber: freezed == aadhaarNumber
                ? _value.aadhaarNumber
                : aadhaarNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            fatherName: freezed == fatherName
                ? _value.fatherName
                : fatherName // ignore: cast_nullable_to_non_nullable
                      as String?,
            motherName: freezed == motherName
                ? _value.motherName
                : motherName // ignore: cast_nullable_to_non_nullable
                      as String?,
            dob: freezed == dob
                ? _value.dob
                : dob // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            state: freezed == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            pincode: freezed == pincode
                ? _value.pincode
                : pincode // ignore: cast_nullable_to_non_nullable
                      as String?,
            allowLogin: null == allowLogin
                ? _value.allowLogin
                : allowLogin // ignore: cast_nullable_to_non_nullable
                      as bool,
            feeStatus: freezed == feeStatus
                ? _value.feeStatus
                : feeStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            dueAmount: freezed == dueAmount
                ? _value.dueAmount
                : dueAmount // ignore: cast_nullable_to_non_nullable
                      as String?,
            enrollmentId: freezed == enrollmentId
                ? _value.enrollmentId
                : enrollmentId // ignore: cast_nullable_to_non_nullable
                      as int?,
            courses: freezed == courses
                ? _value.courses
                : courses // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudentDtoImplCopyWith<$Res>
    implements $StudentDtoCopyWith<$Res> {
  factory _$$StudentDtoImplCopyWith(
    _$StudentDtoImpl value,
    $Res Function(_$StudentDtoImpl) then,
  ) = __$$StudentDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'student_id') int id,
    @JsonKey(name: 'student_code') String? studentCode,
    String name,
    String mobile,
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
    @JsonKey(name: 'login_enabled') bool allowLogin,
    @JsonKey(name: 'fee_status') String? feeStatus,
    @JsonKey(name: 'due_amount') String? dueAmount,
    @JsonKey(name: 'enrollment_id') int? enrollmentId,
    List<Map<String, dynamic>>? courses,
    @JsonKey(name: 'created_at') dynamic createdAt,
    @JsonKey(name: 'updated_at') dynamic updatedAt,
  });
}

/// @nodoc
class __$$StudentDtoImplCopyWithImpl<$Res>
    extends _$StudentDtoCopyWithImpl<$Res, _$StudentDtoImpl>
    implements _$$StudentDtoImplCopyWith<$Res> {
  __$$StudentDtoImplCopyWithImpl(
    _$StudentDtoImpl _value,
    $Res Function(_$StudentDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentCode = freezed,
    Object? name = null,
    Object? mobile = null,
    Object? aadhaarNumber = freezed,
    Object? fatherName = freezed,
    Object? motherName = freezed,
    Object? dob = freezed,
    Object? gender = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? state = freezed,
    Object? city = freezed,
    Object? pincode = freezed,
    Object? allowLogin = null,
    Object? feeStatus = freezed,
    Object? dueAmount = freezed,
    Object? enrollmentId = freezed,
    Object? courses = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$StudentDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        studentCode: freezed == studentCode
            ? _value.studentCode
            : studentCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        mobile: null == mobile
            ? _value.mobile
            : mobile // ignore: cast_nullable_to_non_nullable
                  as String,
        aadhaarNumber: freezed == aadhaarNumber
            ? _value.aadhaarNumber
            : aadhaarNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        fatherName: freezed == fatherName
            ? _value.fatherName
            : fatherName // ignore: cast_nullable_to_non_nullable
                  as String?,
        motherName: freezed == motherName
            ? _value.motherName
            : motherName // ignore: cast_nullable_to_non_nullable
                  as String?,
        dob: freezed == dob
            ? _value.dob
            : dob // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        state: freezed == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        pincode: freezed == pincode
            ? _value.pincode
            : pincode // ignore: cast_nullable_to_non_nullable
                  as String?,
        allowLogin: null == allowLogin
            ? _value.allowLogin
            : allowLogin // ignore: cast_nullable_to_non_nullable
                  as bool,
        feeStatus: freezed == feeStatus
            ? _value.feeStatus
            : feeStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        dueAmount: freezed == dueAmount
            ? _value.dueAmount
            : dueAmount // ignore: cast_nullable_to_non_nullable
                  as String?,
        enrollmentId: freezed == enrollmentId
            ? _value.enrollmentId
            : enrollmentId // ignore: cast_nullable_to_non_nullable
                  as int?,
        courses: freezed == courses
            ? _value._courses
            : courses // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentDtoImpl implements _StudentDto {
  const _$StudentDtoImpl({
    @JsonKey(name: 'student_id') required this.id,
    @JsonKey(name: 'student_code') this.studentCode,
    required this.name,
    required this.mobile,
    @JsonKey(name: 'aadhaar_number') this.aadhaarNumber,
    @JsonKey(name: 'father_name') this.fatherName,
    @JsonKey(name: 'mother_name') this.motherName,
    @JsonKey(name: 'date_of_birth') this.dob,
    this.gender,
    this.email,
    this.address,
    this.state,
    this.city,
    this.pincode,
    @JsonKey(name: 'login_enabled') this.allowLogin = false,
    @JsonKey(name: 'fee_status') this.feeStatus,
    @JsonKey(name: 'due_amount') this.dueAmount,
    @JsonKey(name: 'enrollment_id') this.enrollmentId,
    final List<Map<String, dynamic>>? courses,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  }) : _courses = courses;

  factory _$StudentDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentDtoImplFromJson(json);

  @override
  @JsonKey(name: 'student_id')
  final int id;
  @override
  @JsonKey(name: 'student_code')
  final String? studentCode;
  @override
  final String name;
  @override
  final String mobile;
  @override
  @JsonKey(name: 'aadhaar_number')
  final String? aadhaarNumber;
  @override
  @JsonKey(name: 'father_name')
  final String? fatherName;
  @override
  @JsonKey(name: 'mother_name')
  final String? motherName;
  @override
  @JsonKey(name: 'date_of_birth')
  final dynamic dob;
  @override
  final String? gender;
  @override
  final String? email;
  @override
  final String? address;
  @override
  final String? state;
  @override
  final String? city;
  @override
  final String? pincode;
  @override
  @JsonKey(name: 'login_enabled')
  final bool allowLogin;
  @override
  @JsonKey(name: 'fee_status')
  final String? feeStatus;
  @override
  @JsonKey(name: 'due_amount')
  final String? dueAmount;
  @override
  @JsonKey(name: 'enrollment_id')
  final int? enrollmentId;
  final List<Map<String, dynamic>>? _courses;
  @override
  List<Map<String, dynamic>>? get courses {
    final value = _courses;
    if (value == null) return null;
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'created_at')
  final dynamic createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final dynamic updatedAt;

  @override
  String toString() {
    return 'StudentDto(id: $id, studentCode: $studentCode, name: $name, mobile: $mobile, aadhaarNumber: $aadhaarNumber, fatherName: $fatherName, motherName: $motherName, dob: $dob, gender: $gender, email: $email, address: $address, state: $state, city: $city, pincode: $pincode, allowLogin: $allowLogin, feeStatus: $feeStatus, dueAmount: $dueAmount, enrollmentId: $enrollmentId, courses: $courses, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentCode, studentCode) ||
                other.studentCode == studentCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.aadhaarNumber, aadhaarNumber) ||
                other.aadhaarNumber == aadhaarNumber) &&
            (identical(other.fatherName, fatherName) ||
                other.fatherName == fatherName) &&
            (identical(other.motherName, motherName) ||
                other.motherName == motherName) &&
            const DeepCollectionEquality().equals(other.dob, dob) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.allowLogin, allowLogin) ||
                other.allowLogin == allowLogin) &&
            (identical(other.feeStatus, feeStatus) ||
                other.feeStatus == feeStatus) &&
            (identical(other.dueAmount, dueAmount) ||
                other.dueAmount == dueAmount) &&
            (identical(other.enrollmentId, enrollmentId) ||
                other.enrollmentId == enrollmentId) &&
            const DeepCollectionEquality().equals(other._courses, _courses) &&
            const DeepCollectionEquality().equals(other.createdAt, createdAt) &&
            const DeepCollectionEquality().equals(other.updatedAt, updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    studentCode,
    name,
    mobile,
    aadhaarNumber,
    fatherName,
    motherName,
    const DeepCollectionEquality().hash(dob),
    gender,
    email,
    address,
    state,
    city,
    pincode,
    allowLogin,
    feeStatus,
    dueAmount,
    enrollmentId,
    const DeepCollectionEquality().hash(_courses),
    const DeepCollectionEquality().hash(createdAt),
    const DeepCollectionEquality().hash(updatedAt),
  ]);

  /// Create a copy of StudentDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentDtoImplCopyWith<_$StudentDtoImpl> get copyWith =>
      __$$StudentDtoImplCopyWithImpl<_$StudentDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentDtoImplToJson(this);
  }
}

abstract class _StudentDto implements StudentDto {
  const factory _StudentDto({
    @JsonKey(name: 'student_id') required final int id,
    @JsonKey(name: 'student_code') final String? studentCode,
    required final String name,
    required final String mobile,
    @JsonKey(name: 'aadhaar_number') final String? aadhaarNumber,
    @JsonKey(name: 'father_name') final String? fatherName,
    @JsonKey(name: 'mother_name') final String? motherName,
    @JsonKey(name: 'date_of_birth') final dynamic dob,
    final String? gender,
    final String? email,
    final String? address,
    final String? state,
    final String? city,
    final String? pincode,
    @JsonKey(name: 'login_enabled') final bool allowLogin,
    @JsonKey(name: 'fee_status') final String? feeStatus,
    @JsonKey(name: 'due_amount') final String? dueAmount,
    @JsonKey(name: 'enrollment_id') final int? enrollmentId,
    final List<Map<String, dynamic>>? courses,
    @JsonKey(name: 'created_at') final dynamic createdAt,
    @JsonKey(name: 'updated_at') final dynamic updatedAt,
  }) = _$StudentDtoImpl;

  factory _StudentDto.fromJson(Map<String, dynamic> json) =
      _$StudentDtoImpl.fromJson;

  @override
  @JsonKey(name: 'student_id')
  int get id;
  @override
  @JsonKey(name: 'student_code')
  String? get studentCode;
  @override
  String get name;
  @override
  String get mobile;
  @override
  @JsonKey(name: 'aadhaar_number')
  String? get aadhaarNumber;
  @override
  @JsonKey(name: 'father_name')
  String? get fatherName;
  @override
  @JsonKey(name: 'mother_name')
  String? get motherName;
  @override
  @JsonKey(name: 'date_of_birth')
  dynamic get dob;
  @override
  String? get gender;
  @override
  String? get email;
  @override
  String? get address;
  @override
  String? get state;
  @override
  String? get city;
  @override
  String? get pincode;
  @override
  @JsonKey(name: 'login_enabled')
  bool get allowLogin;
  @override
  @JsonKey(name: 'fee_status')
  String? get feeStatus;
  @override
  @JsonKey(name: 'due_amount')
  String? get dueAmount;
  @override
  @JsonKey(name: 'enrollment_id')
  int? get enrollmentId;
  @override
  List<Map<String, dynamic>>? get courses;
  @override
  @JsonKey(name: 'created_at')
  dynamic get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  dynamic get updatedAt;

  /// Create a copy of StudentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentDtoImplCopyWith<_$StudentDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
