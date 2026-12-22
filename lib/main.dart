import 'package:elcenter/core/di/injection_container.dart';
import 'package:elcenter/core/networking/supabase_service.dart';
import 'package:elcenter/elcenter_app.dart';
import 'package:elcenter/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SupabaseService.initSupbase(); // reads Firebase's token on each request
  await setupDependencies();
  runApp(const ElcenterApp());
}
