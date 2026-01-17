import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget proceedButton() {
  return Container(
    height: 56.h,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28.r),
      gradient: const LinearGradient(
        colors: [
          Color(0xff9B4DFF),
          Color(0xffC77DFF),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: Color(0xff9B4DFF).withOpacity(0.8),
          blurRadius: 25,
          spreadRadius: 2,
        ),
      ],
    ),
    alignment: Alignment.center,
    child: Text(
      'Proceed',
      style: TextStyle(
        color: Colors.white,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.none,
      ),
    ),
  );
}
