import 'package:elcenter/core/constants/app_assets.dart';
import 'package:elcenter/features/onboarding/presentation/widgets/onboarding_dots.dart';
import 'package:elcenter/features/onboarding/presentation/widgets/onboarding_temp.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;

  final PageController _onboardingPageController = PageController();

  @override
  Widget build(BuildContext context) {

    final local = AppLocalizations.of(context)!;
    
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            PageView(
              controller: _onboardingPageController,
              onPageChanged: (index){
                setState(() {
                  currentIndex = index;
                  
                });
              },
              children: [
                OnboardingTemp(
                  image: AppImages.onboarding1,
                  title: local.onboarding1Title,
                  subtitle: local.onboarding1subtitle,
                  buttonLabel: local.next,
                  onNext: (){
                    setState(() {
                      currentIndex = 1;
                      _onboardingPageController.animateToPage(1, duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                    });
                  },
                ),
                OnboardingTemp(
                  image: AppImages.onboarding2,
                  title: local.onboarding2Title,
                  subtitle: local.onboarding2subtitle,
                  buttonLabel: local.next,
                  onNext: (){
                    setState(() {
                      currentIndex = 2;
                      _onboardingPageController.animateToPage(2, duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                    });
                  },
                ),
                OnboardingTemp(
                  image: AppImages.onboarding3,
                  title: local.onboarding3Title,
                  subtitle: local.onboarding3subtitle,
                  buttonLabel: local.startNow,
                  isFinalOnboardingScreen: true,
                  onNext: (){},
                ),
              ],
            ),

            Positioned(
              right: 20.w,
              left: 20.w,
              bottom: 100.h,
              child: OnboardingDots(currentIndex: currentIndex,),
            )
          ],
        )
      ),
    );
  }
}