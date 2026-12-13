import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/data/datasources/supabase_user_datasource.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/repos/student_repo.dart';

class StudentRepoImpl{


  final SupabaseDatasource datasource;
  StudentRepoImpl(this.datasource)
}