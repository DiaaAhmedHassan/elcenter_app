import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class AuthRow extends StatelessWidget {
  const AuthRow({
    super.key,
    required this.title,
    required this.action,
    this.onTap,
  });

  final String title;
  final String action;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title),
        SizedBox(width: 5.w),
        TextButton(
          onPressed: onTap,
          child: Text(
            action,
            style: AppTypography.bodySm.copyWith(color: context.colors.primary),
          ),
        ),
      ],
    );
  }
}
