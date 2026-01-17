import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_colors.dart';
import 'package:bal2de_app/features/auth/forget_pass/presentation/forget_password_screen.dart';
import 'package:bal2de_app/features/home/presentation/home_screen.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common_wigdets/custom_textfiled.dart';
import '../../../../common_wigdets/gradient_background.dart';
import '../../../../constants/text_font_style.dart';
import '../../sign_up/presentation/sign_up_screen.dart';
import 'package:get/get.dart';
class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: CommonBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        UIHelper.verticalSpace(50.h),

                        Text(
                          'Login',
                          style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                            color: AppColors.cFFFFFF,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        UIHelper.verticalSpace(10.h),

                        CommonTextFormField(
                          label: '',
                          hintText: 'Example@gmail.com',
                          controller: emailController,
                          prefixIcon: Padding(
                            padding: EdgeInsets.all(12),
                            child: Image.asset(
                              AssetsIcons.emailIcon,
                              height: 10.h,
                              color: Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ),

                        CommonTextFormField(
                          label: '',
                          hintText: '************',
                          controller: passwordController,
                          isPassword: true,
                          obscureText: true,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Image.asset(
                              AssetsIcons.lockIcon,
                              height: 10.h,
                              color: Colors.white.withValues(alpha: 0.60),
                            ),
                          ),
                        ),

                        UIHelper.verticalSpace(12.h),

                        Row(
                          children: [
                            Checkbox(
                              value: rememberMe,
                              fillColor: MaterialStateProperty.resolveWith<Color>(
                                    (states) {
                                  if (states.contains(MaterialState.selected)) {
                                    return AppColors.c8E0CF5;
                                  }
                                  return Colors.white.withOpacity(0.3);
                                },
                              ),
                              checkColor: Colors.white,
                              side: const BorderSide(
                                color: Colors.white,
                                width: 1.5,
                              ),
                              onChanged: (v) {
                                setState(() => rememberMe = v ?? false);
                              },
                            ),

                            Text(
                              'Remember Me',
                              style: TextFontStyle
                                  .textStyle11Roboto4000cFF8717
                                  .copyWith(
                                fontSize: 12.sp,
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {
                                Get.to(() => ForgetPasswordScreen());
                              },
                              child: Text(
                                'Forgot password?',
                                style: TextFontStyle
                                    .textStyle11Roboto4000cFF8717
                                    .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.c8E0CF5,
                                ),
                              ),
                            ),
                          ],
                        ),

                        UIHelper.verticalSpace(24.h),

                        customButton(
                          text: 'Login',
                          onTap: () {
                            Get.to(()=>HomeScreen());
                          },
                        ),

                        UIHelper.verticalSpace(24.h),

                        RichText(
                          text: TextSpan(
                            text: "You Don't Have An Account? ",
                            style: TextFontStyle
                                .textStyle10Urbanist4000c000000
                                .copyWith(
                              fontSize: 14.sp,
                              color:
                              AppColors.cFFFFFF.withValues(alpha: 0.60),
                            ),
                            children: [
                              TextSpan(
                                text: 'Sign Up',
                                style: TextFontStyle
                                    .textStyle10Urbanist4000c000000
                                    .copyWith(
                                  color: AppColors.c8E0CF5,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.to(() => SignupScreen());
                                  },
                              ),
                            ],
                          ),
                        ),

                        UIHelper.verticalSpace(40.h),

                        Text(
                          'Or Log in with',
                          style: TextFontStyle
                              .textStyle11Roboto4000cFF8717
                              .copyWith(
                            fontSize: 14.sp,
                            color: AppColors.cBDBDBD,
                          ),
                        ),

                        UIHelper.verticalSpace(40.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            socialBox(assetPath: AssetsIcons.googleIcon),
                            UIHelper.horizontalSpace(16.w),
                            socialBox(assetPath: AssetsIcons.apple),
                            UIHelper.horizontalSpace(16.w),
                            socialBox(assetPath: AssetsIcons.tiktokIcon),
                            UIHelper.horizontalSpace(16.w),
                            socialBox(assetPath: AssetsIcons.instragramIcon),
                          ],
                        ),

                        UIHelper.verticalSpace(40.h),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget socialBox({
    required String assetPath,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 59,
        height: 59,
        padding: const EdgeInsets.all(16),
        decoration: ShapeDecoration(
          color: Colors.white.withOpacity(0.10),
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              width: 1,
              color: Color(0x7F404040),
            ),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Center(
          child: Image.asset(
            assetPath,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
