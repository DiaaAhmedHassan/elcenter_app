import 'package:elcenter/core/di/injection_container.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/cubit/verification_cubit.dart';
import 'package:elcenter/features/authentication/presentation/screens/role_selection_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signin_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signup_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/verification_screen.dart';
import 'package:elcenter/features/home/presentation/screens/home.dart';
import 'package:elcenter/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {

  /// Each auth screen gets its own cubit, closed when the screen is popped.
  static Widget _withAuth(Widget screen) =>
      BlocProvider(create: (_) => sl<AuthCubit>(), child: screen);

  static Route ongenerateRoute(RouteSettings settings){
    switch(settings.name){
      case RouteNames.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case RouteNames.roleSelectionScreen:
        return MaterialPageRoute(builder: (_) => Roleselectionscreen());
      case RouteNames.signup:
        final isStudent = settings.arguments as bool? ?? true;
        return MaterialPageRoute(builder: (_) => _withAuth(SignupScreen(isStudent: isStudent)));
      case RouteNames.signin:
        final isStudent = settings.arguments as bool? ?? true;
        return MaterialPageRoute(builder: (_) => _withAuth(SigninScreen(isStudent: isStudent)));
      case RouteNames.verification:
        final args = settings.arguments;
        final verification = args is VerificationArgs
            ? args
            : VerificationArgs(
                email: args is String ? args : "diaalion06@gmail.com",
                isStudent: true,
              );
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => VerificationCubit(),
            child: VerificationScreen(
              email: verification.email,
              isStudent: verification.isStudent,
            ),
          ),
        );

        case RouteNames.home:
          return MaterialPageRoute(builder: (_) => Home());
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(
            child: Text('انتهت الصفحات عد'),
          ),
        ));
    }
  }
}