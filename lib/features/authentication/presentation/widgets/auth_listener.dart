import 'package:elcenter/features/authentication/domain/entites/app_user.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_state.dart';
import 'package:elcenter/features/authentication/presentation/utils/failure_message.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Shows errors as a snackbar and forwards success to the screen.
///
/// [onVerificationRequired] fires when sign up worked but the user still has to
/// confirm their email (receives that email address).
class AuthListener extends StatelessWidget {
  const AuthListener({
    super.key,
    required this.onSuccess,
    required this.child,
    this.onVerificationRequired,
  });

  final void Function(AppUser user) onSuccess;
  final void Function(String email)? onVerificationRequired;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        switch (state) {
          case AuthSuccess(:final user):
            onSuccess(user);
          case AuthEmailVerificationRequired(:final email):
            onVerificationRequired?.call(email);
          case AuthError(:final failure):
            final message = failure.localized(AppLocalizations.of(context)!);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          default:
            break;
        }
      },
      child: child,
    );
  }
}
