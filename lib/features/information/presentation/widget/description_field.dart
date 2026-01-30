import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget inputDescription({TextEditingController? controller}) {
  return Container(
    height: 120.h,
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: TextField(
      controller: controller,
      maxLines: null,
      expands: true,
      style: TextStyle(
        color: Colors.white,
        fontSize: 14.sp,
      ),
      decoration: InputDecoration(
        hintText: 'Enter your description...',
        hintStyle: TextStyle(
          color: Colors.white.withOpacity(0.6),
          fontSize: 14.sp,
        ),
        border: InputBorder.none,
      ),
    ),
  );
}
