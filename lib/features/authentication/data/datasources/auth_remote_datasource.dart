
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRemoteDatasource {

final SupabaseClient supabase;

AuthRemoteDatasource({required this.supabase});


Future<void> signUpNewUser(String email, String password) async {
   await supabase.auth.signUp(
    email: email,
    password: password
  );
}

Future<void> signInWithEmail(String email, String password) async {
  await supabase.auth.signInWithPassword(
    email: email,
    password: password
  );
}

}