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


  factory StudentModel.fromJson(Map<String, dynamic> json){
    return StudentModel(
     uid: json['studentId'],
     name: json['studentName'], 
     email: json['studentEmail'],
     phoneNumber: json['studentPhone'], 
     city: json['city'], 
     parentPhoneNumber: json['parentPhone'],
     state: json['state']);
  } 

  Map<String, dynamic> toJson(){
    return {
      'studentId': uid,
      'studentName':name,
      'email':email,
      'studentPhone':phoneNumber,
      'city':city,
      'parentPhone':parentPhoneNumber,
      'state':state
    };
  }
}
