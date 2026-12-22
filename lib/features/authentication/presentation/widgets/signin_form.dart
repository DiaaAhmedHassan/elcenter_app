import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/utils/auth_validators.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_form_card.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_submit_button.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SigninForm extends StatefulWidget {
  const SigninForm({super.key, required this.isStudent});

  final bool isStudent;

  @override
  State<SigninForm> createState() => _SigninFormState();
}

class _SigninFormState extends State<SigninForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final cubit = context.read<AuthCubit>();
    final email = _email.text.trim();
    if (widget.isStudent) {
      cubit.signInStudent(email, _password.text);

      //TODO convert to statless widget
      //TODO never navigate before successfull login
      Navigator.pushReplacementNamed(context, RouteNames.home);
      
    } else {
      cubit.signInTeacher(email, _password.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final v = AuthValidators(l);
    return Form(
      key: _formKey,
      child: AuthFormCard(
        padding: 20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthInput(
              label: l.email,
              hint: l.emailHint,
              controller: _email,
              inputType: TextInputType.emailAddress,
              validator: v.email,
            ),
            SizedBox(height: 16.h),
            AuthInput(
              label: l.password,
              hint: l.passwordHint,
              controller: _password,
              isPassword: true,
            ),
            SizedBox(height: 16.h),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(onPressed: () {}, child: Text(l.forgotPassword)),
            ),
            SizedBox(height: 16.h),
            AuthSubmitButton(
              label: "${l.login} ${widget.isStudent ? l.student : l.teacher}",
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
