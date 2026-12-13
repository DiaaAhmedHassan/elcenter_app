import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';

abstract class TeacherRepo {
  Future<Result<Teacher>> addTeacherToDatabase(Teacher teacher);
}