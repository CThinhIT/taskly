import '../../domain/entities/auth_user.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthUser> login({required String email, required String password});
  Future<AuthUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
}

/// Mock authentication. Accepts any non-empty credentials so the UI flow can
/// be exercised; replace with a real API client later.
class MockAuthDataSource implements AuthRemoteDataSource {
  const MockAuthDataSource();

  @override
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required.');
    }
    return AuthUser(id: 'u1', name: 'Alex Morgan', email: email);
  }

  @override
  Future<AuthUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (firstName.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('Please fill in the required fields.');
    }
    return AuthUser(
      id: 'u1',
      name: '$firstName $lastName'.trim(),
      email: email,
    );
  }
}
