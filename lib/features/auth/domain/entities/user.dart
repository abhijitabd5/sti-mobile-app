import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    @Default('') String firstName,
    @Default('') String lastName,
    required String name,
    String? email,
    String? mobile,
    String? phone,
    String? avatar,
    String? profileImage,
    required String role,
    DateTime? lastLoginAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? emailVerifiedAt,
  }) = _User;
  
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

// Extension for additional user methods
extension UserExtension on User {
  // Check if user is admin
  bool get isAdmin => role.toLowerCase() == 'admin';
  
  // Check if user is super admin
  bool get isSuperAdmin => role.toLowerCase() == 'super_admin';
  
  // Get display name
  String get displayName {
    if (name.trim().isNotEmpty) return name.trim();
    final fullName = '${firstName.trim()} ${lastName.trim()}'.trim();
    if (fullName.isNotEmpty) return fullName;
    if ((email ?? '').trim().isNotEmpty) return email!.trim();
    if ((mobile ?? '').trim().isNotEmpty) return mobile!.trim();
    return 'Admin';
  }
  
  // Get initials for avatar
  String get initials {
    final source = displayName;
    final nameParts = source.trim().split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase();
    } else if (nameParts.isNotEmpty && nameParts.first.isNotEmpty) {
      return nameParts.first[0].toUpperCase();
    } else {
      final fallback = (email ?? mobile ?? 'A').trim();
      return fallback.isNotEmpty ? fallback[0].toUpperCase() : 'A';
    }
  }
  
  // Check if email is verified
  bool get isEmailVerified => emailVerifiedAt != null;
  
  // Check if user has phone number
  bool get hasPhone => phone != null && phone!.isNotEmpty;
  
  // Check if user has avatar
  bool get hasAvatar => (profileImage ?? avatar) != null && (profileImage ?? avatar)!.isNotEmpty;
}
