import 'package:elcenter/core/constants/app_assets.dart';
import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/core/services/mail_service.dart';
import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:elcenter/features/authentication/presentation/cubit/verification_cubit.dart';
import 'package:elcenter/features/authentication/presentation/cubit/verification_state.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_row.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:material_ui/material_ui.dart';

/// Arguments for [RouteNames.verification].
class VerificationArgs {
  const VerificationArgs({required this.email, required this.isStudent});

  final String email;
  final bool isStudent;
}

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({
    super.key,
    required this.email,
    this.isStudent = true,
  });

  final String email;

  /// Needed so we can open the right sign in screen (student / teacher).
  final bool isStudent;

  void _goToSignin(BuildContext context) => Navigator.pushReplacementNamed(
        context,
        RouteNames.signin,
        arguments: isStudent,
      );

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return BlocListener<VerificationCubit, VerificationState>(
      listener: (context, state) {
        switch (state) {
          case VerificationMailOpened():
            _goToSignin(context);
          case VerificationMailFailed():
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(local.couldNotOpenMail)));
          default:
            break;
        }
      },
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppImages.verification, width: 250.w, height: 250.w),
                  Text(
                    local.verifiyEmail,
                    style: AppTypography.headlineLg,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    local.verifyEmailSent,
                    style: AppTypography.titleLg,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h),
                  BlocSelector<VerificationCubit, VerificationState, bool>(
                    selector: (state) => state is VerificationOpening,
                    builder: (context, isOpening) => AppButton(
                      label: local.verify(email),
                      isLoading: isOpening,
                      onPressed: context.read<VerificationCubit>().openMail,
                      backgroundColor: context.appColors.accent,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    local.verificationWarning,
                    style: AppTypography.titleLg,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h),
                  AuthRow(
                    title: local.alreadyHaveAccount,
                    action: local.login,
                    onTap: () => _goToSignin(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
