import 'dart:io';

import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/features/subscription/presentation/subscription_screen.dart';
import 'package:bal2de_app/features/wishlist/presentation/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../common_wigdets/home-background.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';
import '../../information/presentation/information_screen.dart';
import 'camera_screen.dart';
import 'package:get/get.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  File? selectedImage;

  Future<void> pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Effortless Elegance. Refined Style. Every Time.",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle18PoppinsW500.copyWith(
                    fontSize: 26.sp,
                    color: AppColors.cFFFFFF,
                  ),
                ),

                UIHelper.verticalSpace(40.h),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  mainAxisSpacing: 20.h,
                  crossAxisSpacing: 20.w,
                  childAspectRatio: 1,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [

                    _homeCard(
                      icon: AssetsIcons.cameraIcons,
                      isActive: true,
                      onTap: () {
                        Get.to(() => CustomCameraScreen());
                      },
                    ),

                    _homeCard(
                      icon: AssetsIcons.fileIcons,
                      onTap: () async {
                        await pickImageFromGallery();
                      },
                      isActive: false,
                    ),

                    _homeCard(
                      icon: AssetsIcons.payementIcons,
                      onTap: () {
                        Get.to(() => SubscriptionScreen());
                      },
                      isActive: false,
                    ),
                    _homeCard(
                      icon: AssetsIcons.wishlistIcons,
                      onTap: () {
                        Get.to(()=>WishlistScreen());
                      }, isActive: false,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

  Widget _homeCard({
    required String icon,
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
          child: Image.asset(
            icon,
            height: 88.sp,
            color: AppColors.cFFFFFF,
          ),
        ),
      ),
    );
  }

