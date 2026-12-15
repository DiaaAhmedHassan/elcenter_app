import 'package:elcenter/core/errors/guard.dart';
import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/data/datasources/supabase_user_datasource.dart';
import 'package:elcenter/features/authentication/data/models/student_model.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/repos/profile_repo.dart';

class StudentRepoImpl implements ProfileRepo<Student> {
  StudentRepoImpl(this.datasource);

  final SupabaseDatasource datasource;

@override
Future<Result<void>> create(Student profile) =>
    guard<void>(() => datasource.insertStudent(StudentModel.fromEntity(profile)));

  @override
Future<Result<Student>> get(String uid) =>
    guard<Student>(() => datasource.getStudent(uid));

}
