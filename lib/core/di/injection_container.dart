import 'package:elcenter/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;


void setupDependencies(){
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton(() => AuthRemoteDatasource( supabase: sl()));
}