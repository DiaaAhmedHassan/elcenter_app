import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnboardingDots extends StatefulWidget {
 OnboardingDots({super.key,required this.currentIndex});

 int currentIndex;

  @override
  State<OnboardingDots> createState() => _OnboardingDotsState();
}

class _OnboardingDotsState extends State<OnboardingDots> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index){
        print("currentIndex: ${widget.currentIndex}");
        return _buildDot(context, isActive: index == widget.currentIndex);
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