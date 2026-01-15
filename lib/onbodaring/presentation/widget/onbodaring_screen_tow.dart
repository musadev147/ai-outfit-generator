import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/common_wigdets/skip_button.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:bal2de_app/onbodaring/presentation/widget/onboarding_screen_three.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'camera_overlay.dart';
import 'outfit_carousel.dart';

class OnboardingScreenTwo extends StatefulWidget {

   OnboardingScreenTwo({super.key});

  @override
  State<OnboardingScreenTwo> createState() => _OnboardingScreenTwoState();
}

class _OnboardingScreenTwoState extends State<OnboardingScreenTwo> {
  final PageController _pageController =PageController(viewportFraction: 0.32);

  int currentIndex = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pageController.jumpToPage(1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetsImages.onbodaring1,
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 30.w,
                vertical: 250.h, // 🔽 90 → 60
              ),
              child: const CameraOverlay(),
            ),
          ),


          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleIcon(Icons.camera_alt),
                  SkipButton(onTap: (){})
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                 Spacer(),
                SizedBox(
                  height: 100.h,
                  child: OutfitCarousel(),
                ),
                UIHelper.verticalSpace(24.h),
                customButton(
                    text: 'Next',
                    onTap: (){
                      Get.to(()=>OnboardingScreenThree());
                    }
                ),
                UIHelper.verticalSpace(32.h),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _circleIcon(IconData icon) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

}

final List<String> outfitImages = [
  AssetsImages.dressimage2,
  AssetsImages.onbodaring1,
  AssetsImages.dressimage2,
  AssetsImages.dressimage3,

];

