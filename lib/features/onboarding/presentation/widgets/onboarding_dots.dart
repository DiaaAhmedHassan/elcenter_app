import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnboardingDots extends StatelessWidget {
 const OnboardingDots({super.key,required this.currentIndex});

 final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index){
        print("currentIndex: $currentIndex");
        return _buildDot(context, isActive: index == currentIndex);
      }),
    );
  }

  Widget _buildDot(BuildContext context, {required bool isActive}) {
    final c = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8.0.h,
      width: isActive ? 16.0.w : 8.0.w,
      decoration: BoxDecoration(
        color: isActive ? c.primary : c.outline,
        borderRadius: BorderRadius.circular(4.0.r),
      ),
    );
  }
}