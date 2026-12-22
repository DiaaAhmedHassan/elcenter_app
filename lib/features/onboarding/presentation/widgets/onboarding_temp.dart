import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnboardingTemp extends StatelessWidget {
  const OnboardingTemp({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle, 
    required this.onNext, 
    required this.buttonLabel,
    this.isFinalOnboardingScreen = false
  });

  final String image;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final void Function() onNext;
  final bool isFinalOnboardingScreen;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(image, width: 358.w, height: 358.h),
                Text(
                  title,
                  style: AppTypography.headlineLg,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                Text(
                  subtitle,
                  style: AppTypography.bodyLg,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          Positioned(
            right: 10.w,
            left: 10.w,
            bottom: 30.h,
            child: AppButton(
              suffixIcon: Icons.arrow_forward,
              label: buttonLabel,
              onPressed: onNext,
              backgroundColor: isFinalOnboardingScreen? context.appColors.accent: context.colors.primary,
              forgroundColor: isFinalOnboardingScreen? context.appColors.onAccent: context.appColors.onAccent,

            ),
          ),
        ],
      ),
    );
  }
}
