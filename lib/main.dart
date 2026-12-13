import 'package:elcenter/core/di/injection_container.dart';
import 'package:elcenter/core/networking/supabase_service.dart';
import 'package:elcenter/elcenter_app.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
   SupabaseService.initSupbase();
  setupDependencies();
  runApp(const ElcenterApp());
}


