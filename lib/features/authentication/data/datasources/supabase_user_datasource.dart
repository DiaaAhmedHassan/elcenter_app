import 'package:elcenter/features/authentication/data/models/student_model.dart';
import 'package:elcenter/features/authentication/domain/entites/user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseDatasource {

  final SupabaseClient supabase;
 SupabaseDatasource({required this.supabase});
  
  Future<void> addStudentToDatabsa(AppUser user) async{
    if(user is StudentModel){
      supabase.from("students").insert(user.toJson());
    }
  }
}