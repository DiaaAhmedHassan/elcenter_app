import 'package:elcenter/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {

  static Route ongenerateRoute(RouteSettings settings){
    switch(settings.name){
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(
          body: Center(
            child: Text('انتهت الصفحات عد'),
          ),
        ));
    }
  }
}