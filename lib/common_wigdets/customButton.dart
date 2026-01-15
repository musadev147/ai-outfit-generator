import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class customButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double width;
  final double height;

  const customButton({
    super.key,
    required this.text,
    required this.onTap,
    this.width = 343,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width.w,
        height: height.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.white, width: 1),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFB84DFF),
              Color(0xFF8A00E5),
            ],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFFFFFFF),
              spreadRadius: 1,
            ),
            BoxShadow(
              color: Color(0xFFF3E9F8),
              spreadRadius: 1,
            ),
            BoxShadow(
              color: Color(0x279400E5),
              blurRadius: 4.85,
              offset: Offset(0, 3.71),
            ),
            BoxShadow(
              color: Color(0x389400E5),
              blurRadius: 13.4,
              offset: Offset(0, 10.27),
            ),
            BoxShadow(
              color: Color(0x2F9400E5),
              blurRadius: 32.26,
              offset: Offset(0, 24.72),
            ),
            BoxShadow(
              color: Color(0x569400E5),
              blurRadius: 107,
              offset: Offset(0, 42),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w500,
            height: 1.64,
          ),
        ),
      ),
    );
  }
}
