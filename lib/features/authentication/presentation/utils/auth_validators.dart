import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class AuthValidators {
  const AuthValidators(this.l);

  final AppLocalizations l;

  factory AuthValidators.of(BuildContext context) =>
      AuthValidators(AppLocalizations.of(context)!);

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  String? notEmpty(String? v) =>
      (v == null || v.trim().isEmpty) ? l.fieldRequired : null;

  String? email(String? v) =>
      notEmpty(v) ?? (_emailRegex.hasMatch(v!.trim()) ? null : l.invalidEmail);

  String? password(String? v) =>
      notEmpty(v) ?? (v!.length < 6 ? l.passwordTooShort : null);

  String? number(String? v) =>
      notEmpty(v) ?? (int.tryParse(v!.trim()) == null ? l.invalidNumber : null);

  String? Function(String?) confirmPassword(TextEditingController original) =>
      (v) => v != original.text ? l.passwordsDontMatch : null;
}
