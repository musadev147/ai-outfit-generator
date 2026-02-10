import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common_wigdets/home-background.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';
import '../../information/presentation/information_screen.dart';
import 'camera_screen.dart';
import 'package:get/get.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Dress Smarter. Look Better. Every Time.",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                  fontSize: 26.sp,
                    color: AppColors.cFFFFFF,
                  ),
                  ),
                  UIHelper.verticalSpace(32.h,),
                Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _homeCard(
                          icon: Icons.camera_alt_outlined,
                          isActive: true,
                          onTap: () {
                            Get.to(()=>CameraScreen());
                          },
                        ),
                        UIHelper.horizontalSpace(20.w),
                        _homeCard(
                          icon: Icons.insert_drive_file_outlined,
                          isActive: false,
                          onTap: () {
                            Get.to(()=>TakeSomeInformationScreen());
                          },
                        ),
                      ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _homeCard({
    required IconData icon,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100.w,
        height: 100.w,
        decoration: ShapeDecoration(
          color: isActive
              ? AppColors.c8BC24C
              : Colors.white.withValues(alpha: 0.08),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1,
              color: isActive
                  ? Colors.transparent
                  : const Color(0x7F404040),
            ),
            borderRadius: BorderRadius.circular(20.r),
          ),
          shadows: isActive
              ? [
            BoxShadow(
              color: AppColors.c8BC24C.withOpacity(0.8),
              blurRadius: 30,
              spreadRadius: 4,
            ),
          ]
              : [],
        ),
        child: Center(
          child: Icon(
            icon,
            size: 36.sp,
            color: AppColors.cFFFFFF,
          ),
        ),
      ),
    );
  }
}
