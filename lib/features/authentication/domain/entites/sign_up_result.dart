import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

/// Outcome of a sign up. [needsVerification] is true when the account exists
/// but the user must confirm the email before a session is created.
class SignUpResult {
  const SignUpResult({required this.user, required this.needsVerification});

  final AppUser user;
  final bool needsVerification;
}
