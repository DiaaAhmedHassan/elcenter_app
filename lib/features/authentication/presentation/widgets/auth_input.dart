import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/features/authentication/presentation/utils/auth_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class AuthInput extends StatefulWidget {
  const AuthInput({
    super.key,
    required this.label,
    this.hint,
    this.inputType,
    this.controller,
    this.isPassword = false,
    this.textDirection,
    this.validator,
    this.onSaved,
  });

  final String label;
  final String? hint;
  final TextInputType? inputType;
  final TextEditingController? controller;
  final bool isPassword;
  final TextDirection? textDirection;
  /// Defaults to "required" when null.
  final String? Function(String?)? validator;
  final void Function(String value)? onSaved;

  @override
  State<AuthInput> createState() => _AuthInputState();
}

class _AuthInputState extends State<AuthInput> {
   bool obsecureText = false;


  @override
  void initState() {
    super.initState();
    if(widget.isPassword) obsecureText = true;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: AppTypography.titleMd),
        SizedBox(height: 6.h),
        TextFormField(
          textDirection: widget.textDirection,
          controller: widget.controller,
          keyboardType: widget.inputType,
          obscureText: obsecureText,
          validator: widget.validator ?? AuthValidators.of(context).notEmpty,
          onSaved: (v) => widget.onSaved?.call(v?.trim() ?? ''),
          decoration: InputDecoration(
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        obsecureText = !obsecureText;
                      });
                    },
                    icon: Icon(
                      obsecureText
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  )
                : null,
            hintText: widget.hint,
          ),
        ),
      ],
    );
  }
}
