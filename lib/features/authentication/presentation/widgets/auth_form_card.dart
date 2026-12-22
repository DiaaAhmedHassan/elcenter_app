import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

/// The bordered surface shared by the sign-in and sign-up forms.
class AuthFormCard extends StatelessWidget {
  const AuthFormCard({super.key, required this.child, this.padding = 16});

  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: padding.w, vertical: padding.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: BoxBorder.all(color: context.colors.outline),
      ),
      child: child,
    );
  }
}
