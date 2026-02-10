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
          border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFA6E56A), // top glow green
              Color(0xFF78C93C), // bottom deep green
            ],
          ),
          boxShadow: const [
            // outer neon glow
            BoxShadow(
              color: Color(0x668BEA4F),
              blurRadius: 25,
              spreadRadius: 6,
            ),
            // soft inner shadow
            BoxShadow(
              color: Color(0x338BEA4F),
              blurRadius: 40,
              spreadRadius: 12,
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.black,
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
