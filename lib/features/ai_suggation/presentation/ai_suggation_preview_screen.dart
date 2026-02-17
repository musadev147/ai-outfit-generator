import 'dart:io';
import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/constants/app_colors.dart';
import 'package:bal2de_app/features/ai/presentation/ai_screen.dart';
import 'package:bal2de_app/features/home/presentation/camera_screen.dart';
import 'package:bal2de_app/features/home/presentation/home_screen.dart';
import 'package:bal2de_app/features/product_details/presentation/product_details_screen.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../constants/text_font_style.dart';
import 'path/to/outfit_all.dart';


class OutfitPreviewScreen extends StatefulWidget {
  const OutfitPreviewScreen({super.key});
  @override
  State<OutfitPreviewScreen> createState() => _OutfitPreviewScreenState();
}

class _OutfitPreviewScreenState extends State<OutfitPreviewScreen> {
  String selectedOutfit = 'assets/outfits/denim1.png';
  final List<String> outfitImages = [
    AssetsImages.dressimage3,
    AssetsImages.dressimage3,
    AssetsImages.dressimage3,
    AssetsImages.dressimage3,
   AssetsImages.dressimage3,
    AssetsImages.dressimage3,
    AssetsImages.dressimage3,
    AssetsImages.dressimage3,

  ];

  int selectedIndex = 1;

  final List<String> outfitNames = [
    'Denim Pants',
    'Casual Denim',
    'Slim Fit Denim',
    'Classic Jeans',
    'Street Denim',
  ];
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      selectedImage = File(image.path);
      debugPrint('Selected image path: ${image.path}');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetsImages.girlImage,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 50.h,
            left: 16.w,
            child: _circleButton(AssetsIcons.closeIcons,(){
              Get.to(()=>HomeScreen());
            }),
          ),
          Positioned(
            top: 50.h,
            right: 16.w,
            child: _albumButton(onTap: () { Get.to(()=>ProductDetailsScreen()); }),
          ),

          Positioned(
            right: 16.w,
            top: 0.45.sh,
            child: _circleButton(
              AssetsIcons.cameraIcons,
                    (){
                Get.to(()=>CustomCameraScreen());
                    }
            ),
          ),
          Positioned(
            bottom: 300.h,
            right: 16.w,
            child: _outfitLabel(),
          ),
          Positioned(
            bottom: 100.h,
            left: 0,
            right: 0,
            child: OutfitAll(
              outfits: outfitImages,
              onChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

          ),

          Positioned(
            bottom: 30.h,
            left: 16.w,
            child: _circleButton(AssetsIcons.messageIcons, () {
              Get.to(()=>AiScreen());
            }),
          ),

          Positioned(
            bottom: 30.h,
            right: 16.w,
            child: _circleButton(AssetsIcons.voiceIcons, () {}),
          ),
        ],
      ),
    );
  }

  Widget _circleButton(String icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.w),
        width: 42.w,
        height: 42.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0x7F404040),
            width: 1,
          ),
        ),
        child: Image.asset(
          icon,
          color: Colors.white,
          height: 15.h,
        ),
      ),
    );
  }


  Widget _albumButton({required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: () async {
        await pickImageFromGallery();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.c8BC24C, AppColors.c8BC24C],
          ),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: const Text(
          'Album',
          style: TextStyle(color: Colors.black),
        ),
      ),
    );
  }

  Widget _outfitLabel() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: const Color(0x7F404040),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.15),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            outfitNames[selectedIndex],
            style: TextFontStyle.textStyle7PoppinsUrbanistB5B5B5.copyWith(
              fontSize: 14.sp,
              color: Colors.white,
            ),
          ),
          UIHelper.horizontalSpace(5.w),
          Image.asset(
            AssetsIcons.dropIcons,
            color: AppColors.cFFFFFF,
            height: 18,
          ),
        ],
      ),
    );
  }

}
