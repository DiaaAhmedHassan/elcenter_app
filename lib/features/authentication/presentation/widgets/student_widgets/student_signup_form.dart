import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_form_card.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/features/authentication/presentation/widgets/basic_info_fields.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_submit_button.dart';
import 'package:elcenter/features/authentication/presentation/widgets/horizontal_inputs.dart';
import 'package:elcenter/features/authentication/presentation/widgets/password_fields.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class StudentSignupForm extends StatefulWidget {
  const StudentSignupForm({super.key});

  @override
  State<StudentSignupForm> createState() => _StudentSignupFormState();
}

class _StudentSignupFormState extends State<StudentSignupForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController parentPhoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    context.read<AuthCubit>().signUpStudent(
          name: fullNameController.text,
          email: emailController.text,
          phone: phoneController.text,
          parentPhone: parentPhoneController.text,
          city: cityController.text,
          stateName: stateController.text,
          password: passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final gap = SizedBox(height: 16.h);
    return Form(
      key: _formKey,
      child: AuthFormCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BasicInfoFields(
              nameController: fullNameController,
              emailController: emailController,
              phoneController: phoneController,
              onName: (x) => fullNameController.text = x,
              onEmail: (x) => emailController.text = x,
              onPhone: (x) => phoneController.text = x,
            ),
            gap,
            AuthInput(
              textDirection: TextDirection.ltr,
              controller: parentPhoneController,
              label: l.parentPhoneNumber,
              hint: l.phoneNumberHint,
              inputType: TextInputType.phone,
              onSaved: (x) => parentPhoneController.text = x,
            ),
            gap,
            HorizontalInputs(children: [
              AuthInput(
                
                controller: cityController,
                label: l.city, hint: l.cityHint, onSaved: (x) => cityController.text = x),
              AuthInput(
                controller: stateController,
                label: l.state, hint: l.stateHint, onSaved: (x) => stateController.text = x),
            ]),
            gap,
            PasswordFields(controller: passwordController),
            SizedBox(height: 12.h),
            AuthSubmitButton(
              label: "${l.signup} ${l.student}",
              onPressed: _submit,
              backgroundColor: context.appColors.accent,
            ),
          ],
        ),
      ),
    );
  }
}
