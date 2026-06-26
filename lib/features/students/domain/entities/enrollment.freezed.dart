// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrollment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Enrollment _$EnrollmentFromJson(Map<String, dynamic> json) {
  return _Enrollment.fromJson(json);
}

/// @nodoc
mixin _$Enrollment {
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

  /// Serializes this Enrollment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnrollmentCopyWith<Enrollment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnrollmentCopyWith<$Res> {
  factory $EnrollmentCopyWith(
    Enrollment value,
    $Res Function(Enrollment) then,
  ) = _$EnrollmentCopyWithImpl<$Res, Enrollment>;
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
class _$EnrollmentCopyWithImpl<$Res, $Val extends Enrollment>
    implements $EnrollmentCopyWith<$Res> {
  _$EnrollmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Enrollment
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

  /// Create a copy of Enrollment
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
abstract class _$$EnrollmentImplCopyWith<$Res>
    implements $EnrollmentCopyWith<$Res> {
  factory _$$EnrollmentImplCopyWith(
    _$EnrollmentImpl value,
    $Res Function(_$EnrollmentImpl) then,
  ) = __$$EnrollmentImplCopyWithImpl<$Res>;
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
class __$$EnrollmentImplCopyWithImpl<$Res>
    extends _$EnrollmentCopyWithImpl<$Res, _$EnrollmentImpl>
    implements _$$EnrollmentImplCopyWith<$Res> {
  __$$EnrollmentImplCopyWithImpl(
    _$EnrollmentImpl _value,
    $Res Function(_$EnrollmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Enrollment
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
      _$EnrollmentImpl(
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
class _$EnrollmentImpl extends _Enrollment {
  const _$EnrollmentImpl({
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
  }) : super._();

  factory _$EnrollmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnrollmentImplFromJson(json);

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
    return 'Enrollment(id: $id, studentInternalId: $studentInternalId, courseId: $courseId, status: $status, enrollmentDate: $enrollmentDate, totalFee: $totalFee, paidAmount: $paidAmount, dueAmount: $dueAmount, extraDiscount: $extraDiscount, hostelOpted: $hostelOpted, messOpted: $messOpted, remarks: $remarks, course: $course, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnrollmentImpl &&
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

  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnrollmentImplCopyWith<_$EnrollmentImpl> get copyWith =>
      __$$EnrollmentImplCopyWithImpl<_$EnrollmentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnrollmentImplToJson(this);
  }
}

abstract class _Enrollment extends Enrollment {
  const factory _Enrollment({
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
  }) = _$EnrollmentImpl;
  const _Enrollment._() : super._();

  factory _Enrollment.fromJson(Map<String, dynamic> json) =
      _$EnrollmentImpl.fromJson;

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

  /// Create a copy of Enrollment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnrollmentImplCopyWith<_$EnrollmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StudentDocument _$StudentDocumentFromJson(Map<String, dynamic> json) {
  return _StudentDocument.fromJson(json);
}

/// @nodoc
mixin _$StudentDocument {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'student_id')
  int get studentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'document_type')
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_path')
  String get filePath => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  bool get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  dynamic get createdAt => throw _privateConstructorUsedError;

  /// Serializes this StudentDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentDocumentCopyWith<StudentDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentDocumentCopyWith<$Res> {
  factory $StudentDocumentCopyWith(
    StudentDocument value,
    $Res Function(StudentDocument) then,
  ) = _$StudentDocumentCopyWithImpl<$Res, StudentDocument>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'student_id') int studentId,
    @JsonKey(name: 'document_type') String type,
    @JsonKey(name: 'file_path') String filePath,
    @JsonKey(name: 'is_verified') bool isVerified,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });
}

/// @nodoc
class _$StudentDocumentCopyWithImpl<$Res, $Val extends StudentDocument>
    implements $StudentDocumentCopyWith<$Res> {
  _$StudentDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? type = null,
    Object? filePath = null,
    Object? isVerified = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as int,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            filePath: null == filePath
                ? _value.filePath
                : filePath // ignore: cast_nullable_to_non_nullable
                      as String,
            isVerified: null == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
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
abstract class _$$StudentDocumentImplCopyWith<$Res>
    implements $StudentDocumentCopyWith<$Res> {
  factory _$$StudentDocumentImplCopyWith(
    _$StudentDocumentImpl value,
    $Res Function(_$StudentDocumentImpl) then,
  ) = __$$StudentDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'student_id') int studentId,
    @JsonKey(name: 'document_type') String type,
    @JsonKey(name: 'file_path') String filePath,
    @JsonKey(name: 'is_verified') bool isVerified,
    @JsonKey(name: 'created_at') dynamic createdAt,
  });
}

/// @nodoc
class __$$StudentDocumentImplCopyWithImpl<$Res>
    extends _$StudentDocumentCopyWithImpl<$Res, _$StudentDocumentImpl>
    implements _$$StudentDocumentImplCopyWith<$Res> {
  __$$StudentDocumentImplCopyWithImpl(
    _$StudentDocumentImpl _value,
    $Res Function(_$StudentDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? type = null,
    Object? filePath = null,
    Object? isVerified = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$StudentDocumentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as int,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        filePath: null == filePath
            ? _value.filePath
            : filePath // ignore: cast_nullable_to_non_nullable
                  as String,
        isVerified: null == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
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
class _$StudentDocumentImpl implements _StudentDocument {
  const _$StudentDocumentImpl({
    required this.id,
    @JsonKey(name: 'student_id') required this.studentId,
    @JsonKey(name: 'document_type') required this.type,
    @JsonKey(name: 'file_path') required this.filePath,
    @JsonKey(name: 'is_verified') this.isVerified = false,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$StudentDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentDocumentImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'student_id')
  final int studentId;
  @override
  @JsonKey(name: 'document_type')
  final String type;
  @override
  @JsonKey(name: 'file_path')
  final String filePath;
  @override
  @JsonKey(name: 'is_verified')
  final bool isVerified;
  @override
  @JsonKey(name: 'created_at')
  final dynamic createdAt;

  @override
  String toString() {
    return 'StudentDocument(id: $id, studentId: $studentId, type: $type, filePath: $filePath, isVerified: $isVerified, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentDocumentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            const DeepCollectionEquality().equals(other.createdAt, createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    studentId,
    type,
    filePath,
    isVerified,
    const DeepCollectionEquality().hash(createdAt),
  );

  /// Create a copy of StudentDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentDocumentImplCopyWith<_$StudentDocumentImpl> get copyWith =>
      __$$StudentDocumentImplCopyWithImpl<_$StudentDocumentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentDocumentImplToJson(this);
  }
}

abstract class _StudentDocument implements StudentDocument {
  const factory _StudentDocument({
    required final int id,
    @JsonKey(name: 'student_id') required final int studentId,
    @JsonKey(name: 'document_type') required final String type,
    @JsonKey(name: 'file_path') required final String filePath,
    @JsonKey(name: 'is_verified') final bool isVerified,
    @JsonKey(name: 'created_at') final dynamic createdAt,
  }) = _$StudentDocumentImpl;

  factory _StudentDocument.fromJson(Map<String, dynamic> json) =
      _$StudentDocumentImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'student_id')
  int get studentId;
  @override
  @JsonKey(name: 'document_type')
  String get type;
  @override
  @JsonKey(name: 'file_path')
  String get filePath;
  @override
  @JsonKey(name: 'is_verified')
  bool get isVerified;
  @override
  @JsonKey(name: 'created_at')
  dynamic get createdAt;

  /// Create a copy of StudentDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentDocumentImplCopyWith<_$StudentDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
