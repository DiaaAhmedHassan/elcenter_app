import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/core/shared_widgets/directed_icon.dart';
import 'package:elcenter/core/shared_widgets/icon_container.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class SelectionOptionCard extends StatelessWidget {
  const SelectionOptionCard({
    super.key,
    this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected, 
    this.onTap,
  });

final CustomData? icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: BoxBorder.all(width: isSelected? 2.w: 0, color: context.colors.primary)
      ),
      child: Material(
         color: context.colors.surface,
         clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,

          leading: IconContainer(
            icon: icon?? IconValue(Icons.school),
            iconColor: context.colors.primary,
            backgrondColor: context.colors.primaryContainer,
          ),
        
          title: Text(title, style: AppTypography.titleLg),
          subtitle: Text(
            subtitle,
            style: AppTypography.titleSm,
          ),
        
          trailing: Container(
            width: 25.w,
            height: 25.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected? context.colors.primary: null,
              border: BoxBorder.all(
                width: 2.w,
                color: context.colors.onSurfaceVariant.withValues(alpha: 0.5),
              ),
              
            ),
            child: isSelected? Icon(Icons.check, color: context.colors.surfaceContainer, size: 20.r,): SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}