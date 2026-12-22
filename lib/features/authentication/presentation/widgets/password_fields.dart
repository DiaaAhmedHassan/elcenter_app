import 'package:elcenter/features/authentication/presentation/utils/auth_validators.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

/// Password + confirm-password pair. The caller owns [controller]
/// and reads the password from it on submit.
class PasswordFields extends StatelessWidget {
  const PasswordFields({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final v = AuthValidators(l);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AuthInput(
          textDirection: TextDirection.ltr,
          label: l.password,
          hint: l.passwordHint,
          isPassword: true,
          controller: controller,
          validator: v.password,
        ),
        SizedBox(height: 16.h),
        AuthInput(
          textDirection: TextDirection.ltr,
          label: l.confirmPassword,
          hint: l.confirmPasswordHint,
          isPassword: true,
          validator: v.confirmPassword(controller),
        ),
      ],
    );
  }
}
