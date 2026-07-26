import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  /// Authenticates with [email]/[password]. Throws on invalid credentials.
  Future<AuthUser> login({required String email, required String password});

  /// Registers a new account and returns the authenticated user.
  Future<AuthUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
}
