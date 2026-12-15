import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';
import 'package:elcenter/features/authentication/domain/entites/sign_up_result.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:elcenter/features/authentication/domain/repos/pending_profile_store.dart';

/// Creates the auth account, then parks the profile until the email is
/// verified. Nothing is written to the profile store here.
class SignUpWithProfile<T extends AppUser> {
  SignUpWithProfile(this._auth, this._pending);

  final AuthRepo _auth;
  final PendingProfileStore<T> _pending;

  /// [buildProfile] receives the uid of the freshly created account.
  Future<Result<SignUpResult>> call({
    required String email,
    required String password,
    required T Function(String uid) buildProfile,
  }) async {
    return switch (await _auth.signUp(email: email, password: password)) {
      FailureResult(:final failure) => FailureResult<SignUpResult>(failure),
      Success(:final data) => await _park(data, buildProfile(data.uid)),
    };
  }

  Future<Result<SignUpResult>> _park(NewAccount account, T profile) async {
    final saved = await _pending.save(profile);
    return saved.fold<Result<SignUpResult>>(
      FailureResult<SignUpResult>.new,
      (_) => Success(SignUpResult(
        user: profile,
        needsVerification: account.needsVerification,
      )),
    );
  }
}
