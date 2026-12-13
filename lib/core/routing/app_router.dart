import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/features/authentication/presentation/screens/role_selection_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signin_screen.dart';
import 'package:elcenter/features/authentication/presentation/screens/signup_screen.dart';
import 'package:elcenter/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {

  static Route ongenerateRoute(RouteSettings settings){
    switch(settings.name){
      case RouteNames.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case RouteNames.roleSelectionScreen:
        return MaterialPageRoute(builder: (_) => Roleselectionscreen());
      case RouteNames.signup:
        final isStudent = settings.arguments as bool? ?? true;
        return MaterialPageRoute(builder: (_) => SignupScreen(isStudent: isStudent,));
      case RouteNames.signin:
        final isStudent = settings.arguments as bool? ?? true;
        return MaterialPageRoute(builder: (_) => SigninScreen(isStudent: isStudent,));
      
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(
            child: Text('انتهت الصفحات عد'),
          ),
        ));
    }
  }
}