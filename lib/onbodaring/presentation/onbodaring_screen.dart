import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:bal2de_app/onbodaring/presentation/widget/onbodaring_screen_tow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../common_wigdets/skip_button.dart';
import '../../constants/app_colors.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0, -0.1),
                  radius: 0.9,
                  colors: [
                    Color(0xAA6A00FF),
                    Colors.black,
                  ],
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, -50.h),
              child: Image.asset(
                AssetsImages.onbodaring4,
              ),
            ),
          ),


          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(right: 20.w, top: 10.h),
                child: SkipButton(
                  onTap: () {
                    // skip onboarding
                  },
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                Text(
                  "Discover What\nLooks Best on You",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),

                UIHelper.verticalSpace(32.h),

                Center(
                  child: customButton(
                    text: 'Next',
                    onTap: () {
                      Get.to(()=>OnboardingScreenTwo());
                    },
                  ),
                ),
                UIHelper.verticalSpace(40.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

