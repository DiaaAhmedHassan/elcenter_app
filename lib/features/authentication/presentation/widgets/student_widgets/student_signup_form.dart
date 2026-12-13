import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/features/authentication/presentation/widgets/horizontal_inputs.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class StudentSignupForm extends StatelessWidget {
  const StudentSignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Form(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: BoxBorder.all(color: context.colors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthInput(label: local.fullName, hint: local.fullNameHint),
            SizedBox(height: 16.h),
            AuthInput(label: local.email, hint: local.emailHint),
            SizedBox(height: 16.h),
            AuthInput(label: local.phoneNumber, hint: local.phoneNumberHint),
            SizedBox(height: 16.h),
            AuthInput(label: local.parentPhoneNumber, hint: local.phoneNumberHint),
            SizedBox(height: 16.h),
            HorizontalInputs(children: [
              AuthInput(label: local.city, hint: local.cityHint,),
              AuthInput(label: local.state, hint: local.stateHint,),
            ]),
            SizedBox(height: 16.h),
            AuthInput(label: local.password, hint: local.passwordHint, isPassword: true,),
            SizedBox(height: 16.h),
            AuthInput(
              label: local.confirmPassword,
              hint: local.confirmPasswordHint,
            ),
            SizedBox(height: 12.h),

            AppButton(
              label: "${local.signup} ${local.student}",
              onPressed: () {},
              backgroundColor: context.appColors.accent,
            ),
          ],
        ),
      ),
    );
  }

  
}
