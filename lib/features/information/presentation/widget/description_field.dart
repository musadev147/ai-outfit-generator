import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget descriptionField() {
  return Container(
    height: 120.h,
    width: double.infinity,
    padding: EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Text(
      'Enter Your Description...',
      style: TextStyle(
        color: Colors.white.withOpacity(0.6),
        fontSize: 14.sp,
        decoration: TextDecoration.none,
      ),
    ),
  );
}
