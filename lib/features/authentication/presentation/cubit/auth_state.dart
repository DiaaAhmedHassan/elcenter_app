import 'package:elcenter/core/errors/failure.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthSuccess extends AuthState {
  const AuthSuccess(this.user);
  final AppUser user;
}

/// Account created, but the user must open the email link before signing in.
final class AuthEmailVerificationRequired extends AuthState {
  const AuthEmailVerificationRequired(this.email);
  final String email;
}

final class AuthError extends AuthState {
  const AuthError(this.failure);
  final Failure failure;
}
