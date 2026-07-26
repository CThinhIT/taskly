import 'package:equatable/equatable.dart';

/// Editable user profile shown on the Settings screen.
class UserProfile extends Equatable {
  const UserProfile({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.role,
    required this.company,
    required this.bio,
    required this.timezone,
    required this.language,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String role;
  final String company;
  final String bio;
  final String timezone;
  final String language;

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0] : '';
    final l = lastName.isNotEmpty ? lastName[0] : '';
    return '$f$l';
  }

  @override
  List<Object?> get props =>
      [firstName, lastName, email, phone, role, company, bio, timezone, language];
}
