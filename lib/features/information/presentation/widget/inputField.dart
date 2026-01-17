import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget inputField({
  required String hint,
  required String icon,
  TextEditingController? controller,
  TextInputType keyboardType = TextInputType.text,
  bool readOnly = false,
  VoidCallback? onTap,
}) {
  return Container(
    margin: EdgeInsets.only(bottom: 12.h),
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    height: 52.h,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(16.r),
    ),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            readOnly: readOnly,
            onTap: onTap,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              decoration: TextDecoration.none,
            ),
            cursorColor: Colors.white,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 14.sp,
              ),
              border: InputBorder.none, // 🔥 underline remove
              isDense: true,
            ),
          ),
        ),
        Image.asset(
          icon,
          color: Colors.white.withOpacity(0.5),
          height: 18.h,
        ),
      ],
    ),
  );
}
