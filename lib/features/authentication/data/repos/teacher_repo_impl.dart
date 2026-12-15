import 'package:elcenter/core/errors/guard.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/data/datasources/supabase_user_datasource.dart';
import 'package:elcenter/features/authentication/data/models/teacher_model.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';
import 'package:elcenter/features/authentication/domain/repos/profile_repo.dart';

class TeacherRepoImpl implements ProfileRepo<Teacher> {
  TeacherRepoImpl(this.datasource);

  final SupabaseDatasource datasource;

  @override
  Future<Result<Teacher>> get(String uid) =>
      guard<Teacher>(() => datasource.getTeacher(uid));

  @override
  Future<Result<void>> create(Teacher profile) => guard<void>(
      () => datasource.insertTeacher(TeacherModel.fromEntity(profile)));
}
