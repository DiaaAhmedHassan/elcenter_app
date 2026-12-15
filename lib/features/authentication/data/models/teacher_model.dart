import 'package:elcenter/features/authentication/domain/entites/teacher.dart';

class TeacherModel extends Teacher {
  TeacherModel({
    required super.uid,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.city,
    required super.subject,
    required super.experiancYears,
  });

  factory TeacherModel.fromEntity(Teacher t) => TeacherModel(
        uid: t.uid,
        name: t.name,
        email: t.email,
        phoneNumber: t.phoneNumber,
        city: t.city,
        subject: t.subject,
        experiancYears: t.experiancYears,
      );

  factory TeacherModel.fromJson(Map<String, dynamic> json){
    return TeacherModel(
      uid: json['teacherId'], 
      name: json['teacherName'], 
      email: json['teacherEmail'],
      phoneNumber: json['teacherPhone'], 
      city: json['city'], 
      subject: json['subject'], 
      experiancYears: json['experianceYears']);
  }

  Map<String, dynamic> toJson(){
    return {
      'teacherId':uid,
      'teacherName':name,
      'teacherEmail':email, 
      'teacherPhone':phoneNumber,
      'city':city,
      'subject':subject,
      'experianceYears':experiancYears
    };
  }
}
