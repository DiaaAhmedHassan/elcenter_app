import 'package:elcenter/core/di/injection_container.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/screens/role_selection_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signin_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signup_screen.dart';
import 'package:elcenter/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';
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
      
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(
            child: Text('انتهت الصفحات عد'),
          ),
        ));
    }
  }
}