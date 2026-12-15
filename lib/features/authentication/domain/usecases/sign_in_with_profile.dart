import 'package:elcenter/core/errors/failure.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:elcenter/features/authentication/domain/repos/pending_profile_store.dart';
import 'package:elcenter/features/authentication/domain/repos/profile_repo.dart';

/// Signs in (verified email only), then returns the profile of type [T].
/// On the first verified sign-in the parked sign-up data is registered in
/// the profile store. Any failure signs the user out again, which also
/// keeps a teacher account out of the student flow and vice versa.
class SignInWithProfile<T extends AppUser> {
  SignInWithProfile(this._auth, this._profiles, this._pending);

  final AuthRepo _auth;
  final ProfileRepo<T> _profiles;
  final PendingProfileStore<T> _pending;

  Future<Result<T>> call({
    required String email,
    required String password,
  }) async {
    return switch (await _auth.signIn(email: email, password: password)) {
      FailureResult(:final failure) => FailureResult<T>(failure),
      Success(:final data) => await _resolve(data),
    };
  }

  Future<Result<T>> _resolve(String uid) async {
    final existing = await _profiles.get(uid);
    final result = _isMissing(existing) ? await _register(uid) : existing;
    if (result is FailureResult<T>) await _auth.signOut();
    return result;
  }

  bool _isMissing(Result<T> r) =>
      r is FailureResult<T> && r.failure is NotFoundFailure;

  Future<Result<T>> _register(String uid) async {
    return switch (await _pending.read(uid)) {
      FailureResult(:final failure) => FailureResult<T>(failure),
      Success(:final data) => data == null
          ? FailureResult<T>(const NotFoundFailure())
          : await _create(data),
    };
  }

  Future<Result<T>> _create(T profile) async {
    final created = await _profiles.create(profile);
    if (created is FailureResult<void>) {
      return FailureResult<T>(created.failure);
    }
    await _pending.clear(profile.uid);
    return Success(profile);
  }
}
