import 'package:bal2de_app/features/information/presentation/information_screen.dart';
import 'package:bal2de_app/features/product_details/presentation/product_details_screen.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_font_style.dart';

Future<void> showCleanConfirmDialog(
    BuildContext context, {
      required VoidCallback onYes,
      VoidCallback? onNo,
    }) {
  return showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.6),
    builder: (context) {
      return Center(
        child: Container(
          width: 320.w,
          padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 24.w),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.85),
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Keep here like this?',
                style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                  color: AppColors.cFFFFFF,
                  decoration: TextDecoration.none,
                  fontSize: 20.sp,
                ),
              ),

              UIHelper.verticalSpace(28.h),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        if (onNo != null) onNo();
                      },
                      child: Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade800,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'No',
                          style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                            fontSize: 14.sp,
                            color: Colors.white,
                            decoration: TextDecoration.none,

                          ),
                        ),
                      ),
                    ),
                  ),

                  UIHelper.horizontalSpace(16.w),

                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(()=>TakeSomeInformationScreen());
                      },
                      child: Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.c8BC24C,
                              AppColors.c8BC24C,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.c8BC24C.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Yes',
                          style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                            color: Colors.white,
                            decoration: TextDecoration.none,

                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
