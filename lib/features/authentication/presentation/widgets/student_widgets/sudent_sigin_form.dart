import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SigninForm extends StatelessWidget {
  const SigninForm({super.key, required this.isStudent});

  final bool isStudent;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.surface, 
        border: BoxBorder.all(color: context.colors.outline),
        borderRadius: BorderRadius.circular(16.r)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthInput(label: local.email, hint: local.emailHint,),
          SizedBox(height: 16.h,),
          AuthInput(label: local.password, hint: local.passwordHint, isPassword: true,),
          SizedBox(height: 16.h,),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(onPressed: (){}, child: Text(local.forgotPassword))), 
          SizedBox(height: 16.h,),
          AppButton(label:"${local.login} ${isStudent? local.student: local.teacher}", onPressed: (){})

        ],
      ),
    );
  }
}