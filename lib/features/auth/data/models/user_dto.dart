import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    required String mobile,
    String? email,
    required String role,
    @JsonKey(name: 'profile_image') String? profileImage,
    @JsonKey(name: 'last_login_at') String? lastLoginAt,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

// Extension to convert DTO to Entity
extension UserDtoExtension on UserDto {
  User toEntity() {
    final normalizedFullName = '$firstName $lastName'.trim();

    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      name: normalizedFullName.isEmpty ? mobile : normalizedFullName,
      email: email,
      mobile: mobile,
      phone: mobile,
      avatar: profileImage,
      profileImage: profileImage,
      role: role,
      createdAt: null,
      lastLoginAt: lastLoginAt != null ? DateTime.tryParse(lastLoginAt!) : null,
      updatedAt: null,
      emailVerifiedAt: null,
    );
  }
}
