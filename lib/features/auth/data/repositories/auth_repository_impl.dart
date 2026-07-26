import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final AuthRemoteDataSource _dataSource;

  @override
  Future<AuthUser> login({required String email, required String password}) {
    return _dataSource.login(email: email, password: password);
  }

  @override
  Future<AuthUser> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) {
    return _dataSource.register(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
  }
}
