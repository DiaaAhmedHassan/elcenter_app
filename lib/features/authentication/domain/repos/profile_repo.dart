import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

/// Persistent profile storage (Supabase), keyed by the auth uid.
abstract class ProfileRepo<T extends AppUser> {
  /// `NotFoundFailure` when the uid has no profile row.
  Future<Result<T>> get(String uid);

  Future<Result<void>> create(T profile);
}
