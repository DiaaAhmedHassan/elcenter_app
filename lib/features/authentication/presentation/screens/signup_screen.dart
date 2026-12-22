
import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/core/shared_widgets/directed_icon.dart';
import 'package:elcenter/core/shared_widgets/icon_container.dart';
import 'package:elcenter/features/authentication/presentation/screens/verification_screen.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_listener.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_row.dart';
import 'package:elcenter/features/authentication/presentation/widgets/student_widgets/student_signup_form.dart';
import 'package:elcenter/features/authentication/presentation/widgets/teacher_widgets/teacher_signup_form.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key, required this.isStudent});

  final bool isStudent;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return AuthListener(
      onSuccess: (_) => Navigator.pushReplacementNamed(
        context,
        RouteNames.signin,
        arguments: isStudent,
      ),
      onVerificationRequired: (email) => Navigator.pushReplacementNamed(
        context,
        RouteNames.verification,
        arguments: VerificationArgs(email: email, isStudent: isStudent),
      ),
      child: Scaffold(
        appBar: AppBar(
      
          backgroundColor: Colors.transparent,
          leading: Padding(
            padding:  EdgeInsets.all(8.0.r),
            child: IconContainer(
              backgrondColor: context.colors.surface,
              padding: 2,
              border: BoxBorder.all(width: 1, color: context.colors.outline),
              iconColor: context.colors.onSurface,
              icon: IconValue(Icons.arrow_back), 
              onTap: () => Navigator.pop(context),
              ),
          ),

          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(local.createNewAccount(isStudent? local.student: local.teacher), style: AppTypography.titleLg,),
              Text(local.joinElcenter, style: AppTypography.bodyMd.copyWith(color: context.colors.onSurfaceVariant),),
            ],
          ),

        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 20.h,),
                  isStudent? StudentSignupForm(): TeacherSignupForm(),
                  SizedBox(height: 20.h,),
                  AuthRow(
                    title: local.alreadyHaveAccount,
                    action: local.login,
                    onTap: (){
                       Navigator.pushNamed(context, RouteNames.signin, arguments: isStudent);
                    },
                  ),

                  SizedBox(height: 50.h,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
