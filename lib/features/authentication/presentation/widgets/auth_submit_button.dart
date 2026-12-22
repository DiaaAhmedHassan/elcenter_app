import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:elcenter/features/authentication/presentation/cubit/auth_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// [AppButton] that shows a spinner while the [AuthCubit] is loading.
class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
  });

  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final loading = context.select((AuthCubit c) => c.state is AuthLoading);
    return AppButton(
      label: label,
      isLoading: loading,
      onPressed: onPressed,
      backgroundColor: backgroundColor,
    );
  }
}
