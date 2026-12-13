import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class AuthInput extends StatefulWidget {
  const AuthInput({
    super.key,
    required this.label,
    this.hint,
    this.inputType,
    this.controller,
    this.isPassword = false,
    this.textDirection = TextDirection.ltr
  });

  final String label;
  final String? hint;
  final TextInputType? inputType;
  final TextEditingController? controller;
  final bool isPassword;
  final TextDirection textDirection;
 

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
