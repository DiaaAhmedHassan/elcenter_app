import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/sign_up_result.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_with_profile.dart';

class SignUpStudent {
  SignUpStudent(this._signUp);

  final SignUpWithProfile<Student> _signUp;

  Future<Result<SignUpResult>> call({
    required String name,
    required String email,
    required String phone,
    required String parentPhone,
    required String city,
    required String state,
    required String password,
  }) =>
      _signUp(
        email: email,
        password: password,
        buildProfile: (uid) => Student(
          uid: uid,
          name: name,
          email: email,
          phoneNumber: phone,
          city: city,
          parentPhoneNumber: parentPhone,
          state: state,
        ),
      );
}
