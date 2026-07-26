import 'package:app_todo/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app_todo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:app_todo/features/auth/domain/usecases/login_user.dart';
import 'package:app_todo/features/auth/domain/usecases/register_user.dart';
import 'package:app_todo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  AuthBloc buildBloc() {
    const repo = AuthRepositoryImpl(MockAuthDataSource());
    return AuthBloc(
      loginUser: LoginUser(repo),
      registerUser: RegisterUser(repo),
    );
  }

  test('login authenticates with valid credentials', () async {
    final bloc = buildBloc();
    bloc.add(const LoginSubmitted(email: 'a@b.com', password: 'secret'));
    final state = await bloc.stream
        .firstWhere((s) => s.status == AuthStatus.authenticated);
    expect(state.user?.email, 'a@b.com');
    await bloc.close();
  });

  test('sign up creates an account and authenticates', () async {
    final bloc = buildBloc();
    bloc.add(
      const SignUpSubmitted(
        firstName: 'Alex',
        lastName: 'Morgan',
        email: 'alex@fastboy.net',
        password: 'strongpass1',
      ),
    );
    final state = await bloc.stream
        .firstWhere((s) => s.status == AuthStatus.authenticated);
    expect(state.user?.name, 'Alex Morgan');
    await bloc.close();
  });
}
