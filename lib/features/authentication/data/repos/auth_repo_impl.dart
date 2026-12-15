import 'package:elcenter/core/errors/guard.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this._remote);

  final AuthRemoteDatasource _remote;

  @override
  Future<Result<NewAccount>> signUp({
    required String email,
    required String password,
  }) =>
      guard(() => _remote.signUpNewUser(email, password));

  @override
  Future<Result<String>> signIn({
    required String email,
    required String password,
  }) =>
      guard(() => _remote.signInWithEmail(email, password));

  @override
  Future<Result<void>> signOut() => guard(_remote.signOut);
}
