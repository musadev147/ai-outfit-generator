import 'package:bal2de_app/common_wigdets/pop-Up.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/text_font_style.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// Fake Camera Preview (replace later with real camera)
          Positioned.fill(
            child: Image.asset(
              AssetsImages.onbodaring1, // temporary image
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.15),
            ),
          ),

          Positioned(
            top: 50.h,
            left: 20.w,
            child: _closeButton(context),
          ),

          Positioned.fill(
            child: _cameraFrame(),
          ),

          Positioned(
            bottom: 60.h,
            left: 0,
            right: 0,
            child: Center(
              child: _captureButton(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _closeButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showCleanConfirmDialog(
          context,
          onYes: () {
            Navigator.pop(context); // dialog close
            Navigator.pop(context); // camera screen close
          },
          onNo: () {
            Navigator.pop(context); // শুধু dialog close
          },
        );
      },
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: const Icon(
          Icons.close,
          color: Colors.white,
        ),
      ),
    );
  }


  Widget _cameraFrame() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 120.h),
      child: Stack(
        children: [
          _corner(top: 0, left: 0),
          _corner(top: 0, right: 0),
          _corner(bottom: 0, left: 0),
          _corner(bottom: 0, right: 0),
        ],
      ),
    );
  }

  Widget _corner({
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: 30.w,
        height: 30.w,
        decoration: BoxDecoration(
          border: Border(
            top: top != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
            left: left != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
            right: right != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
            bottom: bottom != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _captureButton() {
    return Container(
      width: 74.w,
      height: 74.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppColors.c8E0CF5,
            AppColors.cDDECFF,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.c8E0CF5.withOpacity(0.9),
            blurRadius: 30,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Center(
        child: Text(
          'Click',
          style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
