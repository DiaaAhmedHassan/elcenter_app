import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

class Student extends AppUser {
  final String parentPhoneNumber;
  final String state;
  Student({
    required super.uid,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.city,
    required this.parentPhoneNumber,
    required this.state,
  });
}
