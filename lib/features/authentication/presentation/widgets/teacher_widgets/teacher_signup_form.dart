import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/utils/auth_validators.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_form_card.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:elcenter/features/authentication/presentation/widgets/basic_info_fields.dart';
import 'package:elcenter/features/authentication/presentation/widgets/auth_submit_button.dart';
import 'package:elcenter/features/authentication/presentation/widgets/horizontal_inputs.dart';
import 'package:elcenter/features/authentication/presentation/widgets/password_fields.dart';
import 'package:elcenter/features/authentication/presentation/widgets/teacher_widgets/education_levels.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class TeacherSignupForm extends StatefulWidget {
  const TeacherSignupForm({super.key});

  @override
  State<TeacherSignupForm> createState() => _TeacherSignupFormState();
}

class _TeacherSignupFormState extends State<TeacherSignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  String _name = '', _email = '', _phone = '', _subject = '', _city = '';
  String _years = '0';

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    context.read<AuthCubit>().signUpTeacher(
          name: _name,
          email: _email,
          phone: _phone,
          subject: _subject,
          city: _city,
          experienceYears: int.parse(_years),
          password: _password.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final v = AuthValidators(l);
    final gap = SizedBox(height: 16.h);
    return Form(
      key: _formKey,
      child: AuthFormCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BasicInfoFields(
              onName: (x) => _name = x,
              onEmail: (x) => _email = x,
              onPhone: (x) => _phone = x,
            ),
            gap,
            AuthInput(label: l.subject, hint: l.subjectHint, onSaved: (x) => _subject = x),
            gap,
            const EducationLevels(),
            gap,
            HorizontalInputs(children: [
              AuthInput(label: l.city, hint: l.cityHint, onSaved: (x) => _city = x),
              AuthInput(
                label: l.expYears,
                hint: l.expYearsHint,
                inputType: TextInputType.number,
                validator: v.number,
                onSaved: (x) => _years = x,
              ),
            ]),
            gap,
            PasswordFields(controller: _password),
            SizedBox(height: 12.h),
            AuthSubmitButton(
              label: "${l.signup} ${l.teacher}",
              onPressed: _submit,
              backgroundColor: context.appColors.accent,
            ),
          ],
        ),
      ),
    );
  }
}
