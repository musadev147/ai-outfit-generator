import 'package:bal2de_app/features/auth/change_pass/presentation/change_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common_wigdets/customButton.dart';
import '../../../../common_wigdets/gradient_background.dart';
import '../../../../constants/app_assets/assets_icons.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../helpers/ui_helpers.dart';


class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});

  final List<TextEditingController> otpControllers =
  List.generate(4, (_) => TextEditingController());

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

                /// Back Button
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
                  'OTP',
                  style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                    color: AppColors.cFFFFFF,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                UIHelper.verticalSpace(12.h),

                /// Subtitle
                Text(
                  'OTP Sent To Your Email Address Example@gmail.com.\nEnter The Code To Proceed.',
                  style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.cFFFFFF.withOpacity(0.6),
                  ),
                ),

                UIHelper.verticalSpace(32.h),

                /// OTP Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    4,
                        (index) => _otpBox(
                      controller: otpControllers[index],
                    ),
                  ),
                ),

                UIHelper.verticalSpace(40.h),

                /// Verify Button
                customButton(
                  text: 'Verify',
                  onTap: () {
                    Get.to(()=>ChangePasswordScreen());
                  },
                ),

                UIHelper.verticalSpace(16.h),

                /// Resend OTP
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don't Receive The OTP? ",
                      style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.cFFFFFF.withOpacity(0.6),
                      ),
                      children: [
                        TextSpan(
                          text: 'Resend OTP',
                          style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.c8E0CF5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// OTP Single Box
  Widget _otpBox({required TextEditingController controller}) {
    return SizedBox(
      width: 64.w,
      height: 64.h,
      child: TextFormField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextFontStyle.textStyle18PoppinsW500.copyWith(
          color: AppColors.cFFFFFF,
          fontSize: 20.sp,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.c1F1731,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
