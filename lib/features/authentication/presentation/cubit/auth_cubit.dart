import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';
import 'package:elcenter/features/authentication/domain/entites/sign_up_result.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_in_with_profile.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_student.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_teacher.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._signUpStudent,
    this._signUpTeacher,
    this._signInStudent,
    this._signInTeacher,
  ) : super(const AuthInitial());

  final SignUpStudent _signUpStudent;
  final SignUpTeacher _signUpTeacher;
  final SignInWithProfile<Student> _signInStudent;
  final SignInWithProfile<Teacher> _signInTeacher;

  Future<void> signUpStudent({
    required String name,
    required String email,
    required String phone,
    required String parentPhone,
    required String city,
    required String stateName,
    required String password,
  }) =>
      _signUp(() => _signUpStudent(
            name: name,
            email: email,
            phone: phone,
            parentPhone: parentPhone,
            city: city,
            state: stateName,
            password: password,
          ));

  Future<void> signUpTeacher({
    required String name,
    required String email,
    required String phone,
    required String subject,
    required String city,
    required int experienceYears,
    required String password,
  }) =>
      _signUp(() => _signUpTeacher(
            name: name,
            email: email,
            phone: phone,
            subject: subject,
            city: city,
            experienceYears: experienceYears,
            password: password,
          ));

  Future<void> signInStudent(String email, String password) =>
      _signIn(() => _signInStudent(email: email, password: password));

  Future<void> signInTeacher(String email, String password) =>
      _signIn(() => _signInTeacher(email: email, password: password));

  Future<void> _signUp(Future<Result<SignUpResult>> Function() action) =>
      _run(action, (r) => r.needsVerification
          ? AuthEmailVerificationRequired(r.user.email)
          : AuthSuccess(r.user));

  Future<void> _signIn(Future<Result<AppUser>> Function() action) =>
      _run(action, AuthSuccess.new);

  Future<void> _run<T>(
    Future<Result<T>> Function() action,
    AuthState Function(T data) onSuccess,
  ) async {
    if (state is AuthLoading) return; // ignore double taps
    emit(const AuthLoading());
    final result = await action();
    if (isClosed) return; // screen was left while waiting
    emit(result.fold<AuthState>(AuthError.new, onSuccess));
  }
}
