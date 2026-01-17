import 'package:bal2de_app/features/auth/login/presentation/login_screen.dart';
import 'package:flutter/gestures.dart';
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


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool agreeTerms = false;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UIHelper.verticalSpace(50.h),
                  Text(
                    'Create Your Account',
                    style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                      color: AppColors.cFFFFFF,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  CommonTextFormField(
                    label: '',
                    hintText: 'Enter Your Firstname',
                    controller: firstNameController,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Image.asset(
                        AssetsIcons.profileIcons,
                        width: 20.w,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),

                  CommonTextFormField(
                    label: '',
                    hintText: 'Enter Your Last Name',
                    controller: lastNameController,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Image.asset(
                        AssetsIcons.profileIcons,
                        width: 20.w,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),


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


                  CommonTextFormField(
                    label: '',
                    hintText: 'Enter Your Password',
                    controller: passwordController,
                    isPassword: true,
                    obscureText: true,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Image.asset(
                        AssetsIcons.lockIcon,
                        width: 20.w,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),


                  CommonTextFormField(
                    label: '',
                    hintText: 'Re-Enter Your Password',
                    controller: confirmPasswordController,
                    isPassword: true,
                    obscureText: true,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Image.asset(
                        AssetsIcons.lockIcon,
                        width: 20.w,
                        height: 20.h,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(16.h),
                  Row(
                    children: [
                      Checkbox(
                        value: agreeTerms,
                        onChanged: (v) {
                          setState(() {
                            agreeTerms = v ?? false;
                          });
                        },
                        side: const BorderSide(color: Colors.white),
                        activeColor: AppColors.c8E0CF5,
                      ),
                      Expanded(
                        child: Text(
                          'I agree to the Terms of Services',
                          style: TextFontStyle.textStyle11Roboto4000cFF8717
                              .copyWith(
                            fontSize: 14.sp,
                            color: AppColors.cFFFFFF.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(24.h),

                  customButton(
                    text: 'Signup',
                    onTap: () {},
                  ),

                  UIHelper.verticalSpace(24.h),

                  RichText(
                    text: TextSpan(
                      text: 'Do You Have An Account? ',
                      style: TextFontStyle
                          .textStyle10Urbanist4000c000000
                          .copyWith(
                        fontSize: 14.sp,
                        color: AppColors.cFFFFFF.withOpacity(0.6),
                      ),
                      children: [
                        TextSpan(
                          text: 'Login',
                          style: TextFontStyle
                              .textStyle10Urbanist4000c000000
                              .copyWith(
                            color: AppColors.c8E0CF5,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          recognizer: TapGestureRecognizer()..onTap=(){
                            Get.to(()=>LoginScreen());
                          }
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
