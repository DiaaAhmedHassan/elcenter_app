import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

/// Holds the sign-up form data between account creation and the first
/// verified sign-in, when it is registered in the profile store.
abstract class PendingProfileStore<T extends AppUser> {
  Future<Result<void>> save(T profile);

  /// `Success(null)` when nothing is pending for [uid].
  Future<Result<T?>> read(String uid);

  Future<Result<void>> clear(String uid);
}
