import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/features/authentication/presentation/widgets/custom_check_box.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class EducationLevels extends StatelessWidget {
  const EducationLevels({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(local.educationalLevels, style: AppTypography.titleMd),
        SizedBox(height: 6.h),
        Row(children: [
          Expanded(child: CustomCheckBox(label: local.primary)),
          SizedBox(width: 8.w),
          Expanded(child: CustomCheckBox(label: local.middle)),
          SizedBox(width: 8.w),
          Expanded(child: CustomCheckBox(label: local.secondary)),
        ]),
      ],
    );
  }
}
