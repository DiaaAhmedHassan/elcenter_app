import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.suffixIcon,
    this.prefixIcon,
    required this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.forgroundColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final Color? backgroundColor;
  final Color? forgroundColor;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final bg = backgroundColor ?? c.primary;
    final fg = forgroundColor ?? c.onPrimary;

    return ElevatedButton(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      backgroundColor: bg,
      foregroundColor: fg
    ),
    onPressed: isLoading ? null : onPressed,
    child: isLoading
      ? SizedBox(
          width: 20.sp,
          height: 20.sp,
          child: CircularProgressIndicator(strokeWidth: 2, color: fg),
        )
      : Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if(prefixIcon != null) ...[
          Icon(prefixIcon, size: 20.sp, color: fg,),
          SizedBox(width: 10.w),
        ],
        Text(label, style: AppTypography.labelLg.copyWith(color: fg)),
        if(suffixIcon != null) ...[
          SizedBox(width: 10.w),
          Icon(suffixIcon, size: 20.sp, color: fg,),
        ],
      ],
    )
    );
  }
}
