import 'package:elcenter/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:elcenter/features/authentication/data/datasources/pending_profile_local_datasource.dart';
import 'package:elcenter/features/authentication/data/datasources/supabase_user_datasource.dart';
import 'package:elcenter/features/authentication/data/models/student_model.dart';
import 'package:elcenter/features/authentication/data/models/teacher_model.dart';
import 'package:elcenter/features/authentication/data/repos/auth_repo_impl.dart';
import 'package:elcenter/features/authentication/data/repos/pending_profile_store_impl.dart';
import 'package:elcenter/features/authentication/data/repos/student_repo_impl.dart';
import 'package:elcenter/features/authentication/data/repos/teacher_repo_impl.dart';
import 'package:elcenter/features/authentication/domain/entites/student.dart';
import 'package:elcenter/features/authentication/domain/entites/teacher.dart';
import 'package:elcenter/features/authentication/domain/repos/auth_repo.dart';
import 'package:elcenter/features/authentication/domain/repos/pending_profile_store.dart';
import 'package:elcenter/features/authentication/domain/repos/profile_repo.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_in_with_profile.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_student.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_teacher.dart';
import 'package:elcenter/features/authentication/domain/usecases/sign_up_with_profile.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

/// Must run after Firebase.initializeApp() and Supabase.initialize().
Future<void> setupDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  sl
    // External
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<SupabaseClient>(() => Supabase.instance.client)
    // Data sources
    ..registerLazySingleton(() => AuthRemoteDatasource(auth: sl()))
    ..registerLazySingleton(() => SupabaseDatasource(supabase: sl()))
    ..registerLazySingleton(() => PendingProfileLocalDatasource(sl()))
    // Repositories
    ..registerLazySingleton<AuthRepo>(() => AuthRepoImpl(sl()))
    ..registerLazySingleton<ProfileRepo<Student>>(() => StudentRepoImpl(sl()))
    ..registerLazySingleton<ProfileRepo<Teacher>>(() => TeacherRepoImpl(sl()))
    ..registerLazySingleton<PendingProfileStore<Student>>(
      () => PendingProfileStoreImpl<Student>(
        datasource: sl(),
        role: 'student',
        toJson: (s) => StudentModel.fromEntity(s).toJson(),
        fromJson: StudentModel.fromJson,
      ),
    )
    ..registerLazySingleton<PendingProfileStore<Teacher>>(
      () => PendingProfileStoreImpl<Teacher>(
        datasource: sl(),
        role: 'teacher',
        toJson: (t) => TeacherModel.fromEntity(t).toJson(),
        fromJson: TeacherModel.fromJson,
      ),
    )
    // Use cases
    ..registerLazySingleton(() => SignUpWithProfile<Student>(sl(), sl()))
    ..registerLazySingleton(() => SignUpWithProfile<Teacher>(sl(), sl()))
    ..registerLazySingleton(() => SignInWithProfile<Student>(sl(), sl(), sl()))
    ..registerLazySingleton(() => SignInWithProfile<Teacher>(sl(), sl(), sl()))
    ..registerLazySingleton(() => SignUpStudent(sl()))
    ..registerLazySingleton(() => SignUpTeacher(sl()))
    // Presentation: a new cubit per screen
    ..registerFactory(() => AuthCubit(sl(), sl(), sl(), sl()));
}
