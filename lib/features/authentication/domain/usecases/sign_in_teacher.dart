import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:elcenter/features/authentication/domain/repos/teacher_repo.dart';

/// Signs in, then checks the account really is a teacher
/// (a student account must not enter the teacher flow).
class SignInTeacher {
  SignInTeacher(this._auth, this._teachers);

  final AuthRepo _auth;
  final TeacherRepo _teachers;

  Future<Result<Teacher>> call({
    required String email,
    required String password,
  }) async {
    return switch (await _auth.signIn(email: email, password: password)) {
      Success(:final data) => await _load(data),
      FailureResult(:final failure) => FailureResult<Teacher>(failure),
    };
  }

  Future<Result<Teacher>> _load(String uid) async {
    final result = await _teachers.getTeacher(uid);
    if (result is FailureResult) await _auth.signOut();
    return result;
  }
}
