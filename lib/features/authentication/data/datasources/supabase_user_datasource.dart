import 'package:elcenter/features/authentication/data/models/student_model.dart';
import 'package:elcenter/features/authentication/data/models/teacher_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Profile rows. Writes are RLS-protected: the Firebase uid (`sub` claim)
/// must equal the row's id column.
class SupabaseDatasource {
  SupabaseDatasource({required this.supabase});

  final SupabaseClient supabase;

  /// Throws [PostgrestException] (PGRST116) when no row matches.
  Future<StudentModel> getStudent(String uid) async {
    final json =
        await supabase.from('students').select().eq('studentId', uid).single();
  
  return StudentModel.fromJson(json);
  }

  Future<TeacherModel> getTeacher(String uid) async {
    final json =
        await supabase.from('teachers').select().eq('teacherId', uid).single();
    return TeacherModel.fromJson(json);
  }

  Future<void> insertStudent(StudentModel student) async {
    await supabase.from('students').insert(student.toJson());
  }

  Future<void> insertTeacher(TeacherModel teacher) async {
    await supabase.from('teachers').insert(teacher.toJson());
  }
}
