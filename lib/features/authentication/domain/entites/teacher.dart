import 'package:elcenter/features/authentication/domain/entites/app_user.dart';

class Teacher extends AppUser {
  final String subject;
  final int experiancYears;

  Teacher({
    required super.uid,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.city,
    required this.subject,
    required this.experiancYears,
  });
}
