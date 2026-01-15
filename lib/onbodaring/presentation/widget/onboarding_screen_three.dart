import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/onbodaring/presentation/widget/animated_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
                  child: _gradientButton(),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradientButton() {
    return Container(
      height: 52.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB84DFF),
            Color(0xFF8A00E5),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x569400E5),
            blurRadius: 80,
          ),
        ],
      ),
      child: const Text(
        "Get Started",
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
