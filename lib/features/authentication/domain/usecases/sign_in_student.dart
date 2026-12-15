import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:elcenter/features/authentication/domain/repos/student_repo.dart';

/// Signs in, then checks the account really is a student
/// (a teacher account must not enter the student flow).
class SignInStudent {
  SignInStudent(this._auth, this._students);

  final AuthRepo _auth;
  final StudentRepo _students;

  Future<Result<Student>> call({
    required String email,
    required String password,
  }) async {
    return switch (await _auth.signIn(email: email, password: password)) {
      Success(:final data) => await _load(data),
      FailureResult(:final failure) => FailureResult<Student>(failure),
    };
  }

  Future<Result<Student>> _load(String uid) async {
    final result = await _students.getStudent(uid);
    if (result is FailureResult) await _auth.signOut();
    return result;
  }
}
