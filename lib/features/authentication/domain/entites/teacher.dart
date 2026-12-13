
class Teacher {
  final String uid;
  final String name;
  final String email;
  final String? image;
  final String phoneNumber;
  final String city;
  final String subject;
  final int experiancYears;

  Teacher({
    required this.uid,
    required this.name,
    required this.email,
    this.image,
    required this.phoneNumber,
    required this.city,
    required this.subject,
    required this.experiancYears,
  });
}
