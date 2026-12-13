import 'dart:core';

import 'package:elcenter/core/result/result.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';

abstract class AuthRepo {


  Future<Result<Student>> signupStudent({
    required String email,
    required String password,
  });
  
  Future<Result<Student>> signinStudent({
    required String email,
    required String password
  });

  Future<Result<Student>> signupTeacher({
    required String email,
    required String password,
  });

  Future<Result<Student>> signinTeacher({
    required String email,
    required String password
  });


}