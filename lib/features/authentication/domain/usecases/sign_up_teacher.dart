import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/sign_up_result.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_with_profile.dart';

class SignUpTeacher {
  SignUpTeacher(this._signUp);

  final SignUpWithProfile<Teacher> _signUp;

  Future<Result<SignUpResult>> call({
    required String name,
    required String email,
    required String phone,
    required String subject,
    required String city,
    required int experienceYears,
    required String password,
  }) =>
      _signUp(
        email: email,
        password: password,
        buildProfile: (uid) => Teacher(
          uid: uid,
          name: name,
          email: email,
          phoneNumber: phone,
          city: city,
          subject: subject,
          experiancYears: experienceYears,
        ),
      );
}
