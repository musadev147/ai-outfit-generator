import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../constants/text_font_style.dart';

Widget header() {
  return Row(
    children: [
      InkWell(
        onTap: Get.back,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.08),
            border: Border.all(
              color: AppColors.c40404080, // border color
              width: 1.9, // border width
            ),
          ),
          child: Image.asset(
            AssetsIcons.appbarIcons,
            height: 18.h,
            color: Colors.white,
          ),
        ),
      ),
      SizedBox(width: 12.w),
      Text(
        'Input Some Information',
        style: TextFontStyle.textStyle10Urbanist4000c000000.copyWith(
          color: AppColors.cFFFFFF,
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.none,
        ),
      ),
    ],
  );
}
