import 'package:elcenter/features/authentication/presentation/utils/auth_validators.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

/// Full name, email and phone: the fields both sign-up forms start with.
class BasicInfoFields extends StatelessWidget {
  const BasicInfoFields({
    super.key,
    required this.onName,
    required this.onEmail,
    required this.onPhone,
    this.nameController,
    this.emailController,
    this.phoneController,
  });

  final void Function(String) onName;
  final void Function(String) onEmail;
  final void Function(String) onPhone;

  final TextEditingController? nameController;
  final TextEditingController? emailController;
  final TextEditingController? phoneController;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final gap = SizedBox(height: 16.h);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AuthInput(
          controller: nameController,
          label: l.fullName, hint: l.fullNameHint, onSaved: onName),
        gap,
        AuthInput(
          controller: emailController,
          textDirection: TextDirection.ltr,
          label: l.email,
          hint: l.emailHint,
          inputType: TextInputType.emailAddress,
          validator: AuthValidators(l).email,
          onSaved: onEmail,
        ),
        gap,
        AuthInput(
          textDirection: TextDirection.ltr,
          controller: phoneController,
          label: l.phoneNumber,
          hint: l.phoneNumberHint,
          inputType: TextInputType.phone,
          onSaved: onPhone,
        ),
      ],
    );
  }
}
