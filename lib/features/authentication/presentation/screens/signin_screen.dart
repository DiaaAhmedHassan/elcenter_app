import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_listener.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_row.dart';
import 'package:elcenter/features/authentication/presentation/widgets/signin_form.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key, required this.isStudent});

  final bool isStudent;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return AuthListener(
      // TODO: replace with navigation to the home screen once it exists.
      onSuccess: (_) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(local.signedInSuccessfully))),
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(isStudent? local.welcomBack: local.welcomBackTeacher, style: AppTypography.headlineLg),
                  Text(
                   isStudent? local.studentRjoin: local.teacherRejoin,
                    style: AppTypography.bodyLg.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  SigninForm(isStudent: isStudent),
                  SizedBox(height: 200.h),
                  AuthRow(
                  title: local.dontHaveAccount, 
                  action: local.signup, 
                  onTap: (){
                    Navigator.pop(context);
                  },),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
