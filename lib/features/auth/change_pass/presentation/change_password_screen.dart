import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common_wigdets/customButton.dart';
import '../../../../common_wigdets/custom_textfiled.dart';
import '../../../../common_wigdets/gradient_background.dart';
import '../../../../constants/app_assets/assets_icons.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../helpers/ui_helpers.dart';


class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpace(20.h),

                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child:  Image.asset(
                    AssetsIcons.leftIcons,
                    height: 24.h,
                    color: Colors.white,
                  ),
                ),

                UIHelper.verticalSpace(32.h),

                /// Title
                Text(
                  'Change Password',
                  style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                    color: AppColors.cFFFFFF,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                /// Subtitle
                Text(
                  'Save And Rest Easy',
                  style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.cFFFFFF.withValues(alpha: 0.60),
                  ),
                ),

                UIHelper.verticalSpace(32.h),

                /// New Password
                CommonTextFormField(
                  label: '',
                  hintText: 'enter your password',
                  controller: passwordController,
                  isPassword: true,
                  obscureText: true,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      AssetsIcons.lockIcon,
                      height: 20.h,
                      color: Colors.white.withValues(alpha: 0.60),
                    ),
                  ),
                ),

                UIHelper.verticalSpace(16.h),

                /// Confirm Password
                CommonTextFormField(
                  label: '',
                  hintText: 'Re-enter you password',
                  controller: confirmPasswordController,
                  isPassword: true,
                  obscureText: true,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      AssetsIcons.lockIcon,
                      height: 20.h,
                      color: Colors.white.withValues(alpha: 0.60),
                    ),
                  ),
                ),

                UIHelper.verticalSpace(40.h),

                /// Confirm Button
                customButton(
                  text: 'Confirm',
                  onTap: () {
                    Get.to(()=>ChangePasswordScreen());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
