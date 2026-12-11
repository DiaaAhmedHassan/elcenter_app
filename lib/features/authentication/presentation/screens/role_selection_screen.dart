import 'package:elcenter/core/constants/app_assets.dart';
import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/core/shared_widgets/directed_icon.dart';
import 'package:elcenter/core/shared_widgets/icon_container.dart';
import 'package:elcenter/features/authentication/presentation/widgets/role_choice.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class Roleselectionscreen extends StatelessWidget {
  const Roleselectionscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Scaffold(
     
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppImages.roleImage, width: 358.w, height: 210.h,), 
                SizedBox(height: 20.h,),
                Text(local.welcomToElcenter, style: AppTypography.headlineLg, textAlign: TextAlign.center,),
                SizedBox(height: 5.h,),
                Text(local.subWelcom, style: AppTypography.bodyLg, textAlign: TextAlign.center,), 
                SizedBox(height: 24.h,),
                RoleChoice(), 
                SizedBox(height: 12.h,),
                Text(local.allLevels, style: AppTypography.labelMd.copyWith(color: context.colors.onSurfaceVariant),),
                SizedBox(height: 20.h,),

              ],
            ),
          ),
        ),
      ),
    );
  }
}