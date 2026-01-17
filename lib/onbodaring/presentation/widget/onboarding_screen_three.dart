import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:bal2de_app/onbodaring/presentation/widget/animated_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../features/auth/login/presentation/login_screen.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetsImages.onboardingImage3,
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.55),
            ),
          ),

          Positioned(
            top: 120.h,
            left: 20.w,
            child: AnimatedPointerLabel(
              text: "Aviator Sunglasses",
              isLeft: true,
              delay: const Duration(milliseconds: 300), lineWidth: 130,
            ),
          ),

          Positioned(
            bottom: 200.h,
            right: 50.w,
            child: AnimatedPointerLabel(
              text: "Dark Pinstripe Suit",
              isLeft: false,
              delay: const Duration(milliseconds: 900), lineWidth: 130,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: customButton(text: "Get Started", onTap: (){
                    Get.to(()=>LoginScreen());
                  }),
                ),
                UIHelper.verticalSpace(24.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
