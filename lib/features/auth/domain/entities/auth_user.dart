import 'package:equatable/equatable.dart';

/// Authenticated user returned after a successful login.
class AuthUser extends Equatable {
  const AuthUser({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  @override
  List<Object?> get props => [id, name, email];
}
