import 'package:elcenter/core/result/result.dart';

typedef NewAccount = ({String uid, bool needsVerification});

/// Credentials only (Firebase). Profile data lives in [ProfileRepo].
abstract class AuthRepo {
  /// Creates the account and sends the verification email.
  /// The user is left signed out until the email is verified.
  Future<Result<NewAccount>> signUp({
    required String email,
    required String password,
  });

  /// Signs in and returns the uid. Fails with `EmailNotVerifiedFailure`
  /// (and signs out) while the email is unverified.
  Future<Result<String>> signIn({
    required String email,
    required String password,
  });

  Future<Result<void>> signOut();
}
