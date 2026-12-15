import 'package:elcenter/features/authentication/domain/entites/student.dart';

class StudentModel extends Student {
  StudentModel({
    required super.uid,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.city,
    required super.parentPhoneNumber,
    required super.state,
  });

  factory StudentModel.fromEntity(Student s) => StudentModel(
        uid: s.uid,
        name: s.name,
        email: s.email,
        phoneNumber: s.phoneNumber,
        city: s.city,
        parentPhoneNumber: s.parentPhoneNumber,
        state: s.state,
      );

  factory StudentModel.fromJson(Map<String, dynamic> json){
    return StudentModel(
     uid: json['studentId'],
     name: json['studentName'], 
     email: json['studentEmail'],
     phoneNumber: json['studentPhone'], 
     parentPhoneNumber: json['parentPhone'],
     city: json['city'], 
     state: json['state']);
  } 

  Map<String, dynamic> toJson(){
    return {
      'studentId': uid,
      'studentName':name,
      'studentEmail':email,
      'studentPhone':phoneNumber,
      'parentPhone':parentPhoneNumber,
      'city':city,
      'state':state
    };
  }
}
