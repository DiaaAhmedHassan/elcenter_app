import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';

abstract class StudentRepo {
  Future<Result<Student>> addStudentToDatabase(Student student);
}