import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_wigdets/customButton.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_font_style.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int selectedPlan = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0C1600),
              Color(0xFF06380E),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 45.h,
                      width: 45.w,
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Image.asset(
                          AssetsIcons.appbarIcons,
                          color: Colors.white,
                        ),
                      ),
                    ),

                     Expanded(
                      child: Center(
                        child: Text(
                          "Subscription",
                          style: TextFontStyle.textStyle12Poppins400cFFFFFF.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 45,
                      width: 45,
                    ),
                  ],
                ),

                UIHelper.verticalSpace(30.h),

                 Text(
                  "Unlock Unlimited Slides",
                  style: TextFontStyle.textStyle20PoppinsW400.copyWith(
                    color: Colors.white,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                 Text(
                  "Capture, enhance, and save slides\ninstantly — with no limits.",
                  style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                    color: Colors.white70,
                    fontSize: 14.sp,
                  ),
                ),

                UIHelper.verticalSpace(30.h),
                Row(
                  children: [
                    Expanded(child: planCard(0)),
                    const SizedBox(width: 12),
                    Expanded(child: planCard(1)),
                  ],
                ),

                UIHelper.verticalSpace(40.h),

                customButton(
                  text: "Start Unlimited Access",
                  onTap: () {
                  },
                ),              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget planCard(int index) {
    bool isSelected = selectedPlan == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPlan = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: isSelected
              ? const LinearGradient(
            colors: [
              AppColors.c8BC24C,
              AppColors.c8BC24C,
            ],  )
              : LinearGradient(
            colors: [
              Colors.white.withOpacity(0.04),
              Colors.white.withOpacity(0.02),
            ],
          ),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : Colors.white.withOpacity(0.2),
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: Colors.greenAccent.withOpacity(0.6),
              blurRadius:0,
              spreadRadius: 0,
            )
          ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              index == 0 ? "Monthly" : "Annual",
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              index == 0 ? "\$6.99  / month" : "\$49.99  / year",
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            UIHelper.verticalSpace(6.h),
            Text(
              index == 0
                  ? "\$6.99 billed monthly"
                  : "\$49.99 billed yearly",
              style: TextStyle(
                color: isSelected
                    ? Colors.black87
                    : Colors.white70,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
