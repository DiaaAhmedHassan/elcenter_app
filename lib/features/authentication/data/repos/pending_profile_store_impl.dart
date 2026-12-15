import 'package:elcenter/core/errors/guard.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/data/datasources/pending_profile_local_datasource.dart';
import 'package:elcenter/features/authentication/domain/entites/app_user.dart';
import 'package:elcenter/features/authentication/domain/repos/pending_profile_store.dart';

/// One instance per role; [toJson]/[fromJson] are the model's own mappers.
class PendingProfileStoreImpl<T extends AppUser>
    implements PendingProfileStore<T> {
  PendingProfileStoreImpl({
    required this.datasource,
    required this.role,
    required this.toJson,
    required this.fromJson,
  });

  final PendingProfileLocalDatasource datasource;
  final String role;
  final Map<String, dynamic> Function(T profile) toJson;
  final T Function(Map<String, dynamic> json) fromJson;

  String _key(String uid) => 'pending_profile_${role}_$uid';

  @override
  Future<Result<void>> save(T profile) =>
      guard<void>(() => datasource.write(_key(profile.uid), toJson(profile)));

  @override
  Future<Result<T?>> read(String uid) => guard<T?>(() async {
        final json = datasource.read(_key(uid));
        return json == null ? null : fromJson(json);
      });

  @override
  Future<Result<void>> clear(String uid) =>
      guard<void>(() => datasource.remove(_key(uid)));
}
