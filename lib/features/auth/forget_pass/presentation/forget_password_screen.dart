import 'package:bal2de_app/features/auth/otp_verifiy/presentation/otp_verify_email_screen.dart';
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


class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final emailController = TextEditingController();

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
                  'Forget Password',
                  style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                    color: AppColors.cFFFFFF,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                UIHelper.verticalSpace(12.h),

                /// Subtitle
                Text(
                  'Please Enter Your Email Address To Reset Your Password',
                  style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.cFFFFFF.withOpacity(0.6),
                  ),
                ),

                UIHelper.verticalSpace(32.h),

                /// Email Field
                CommonTextFormField(
                  label: '',
                  hintText: 'Example@gmail.com',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Image.asset(
                      AssetsIcons.emailIcon,
                      width: 20.w,
                      height: 20.h,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ),

                UIHelper.verticalSpace(40.h),

                /// Continue Button
                customButton(
                  text: 'Continue',
                  onTap: () {

                    Get.to(()=>OtpScreen());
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
