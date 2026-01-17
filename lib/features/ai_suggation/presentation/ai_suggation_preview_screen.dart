import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/constants/app_colors.dart';
import 'package:bal2de_app/features/product_details/presentation/product_details_screen.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/text_font_style.dart';
import '../../../onbodaring/presentation/widget/outfit_carousel.dart';
class OutfitPreviewScreen extends StatefulWidget {
  const OutfitPreviewScreen({super.key});

  @override
  State<OutfitPreviewScreen> createState() => _OutfitPreviewScreenState();
}

class _OutfitPreviewScreenState extends State<OutfitPreviewScreen> {
  String selectedOutfit = 'assets/outfits/denim1.png';

  final List<String> outfitImages = [
    'assets/outfits/denim1.png',
    'assets/outfits/denim2.png',
    'assets/outfits/denim3.png',
    'assets/outfits/denim4.png',
    'assets/outfits/denim5.png',
  ];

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
            child: _circleButton(AssetsIcons.closeIcons),
          ),
          Positioned(
            top: 50.h,
            right: 16.w,
            child: _albumButton(onTap: () { Get.to(()=>ProductDetailsScreen()); }),
          ),

          Positioned(
            right: 16.w,
            top: 0.45.sh,
            child: _circleButton(AssetsIcons.cameraIcons),
          ),

          Positioned(
            bottom: 200.h,
            right: 16.w,
            child: _outfitLabel(),
          ),

          Positioned(
            bottom: 58.h,
            left: 0,
            right: 0,
            child: OutfitCarousel(),
          ),
        ],
      ),
    );
  }


  Widget _circleButton(String icon) {
    return Container(
      padding: EdgeInsets.all(8.w),
      width: 42.w,
      height: 42.w,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: Color(0x7F404040),
          width: 1,
        ),
      ),

      child: Image.asset(icon, color: Colors.white,height: 15.h,),
    );
  }

  Widget _albumButton({required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.c8E0CF5, AppColors.c8E0CF5],
          ),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: const Text(
          'Album',
          style: TextStyle(color: Colors.white),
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
          color: Color(0x7F404040),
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
            'Denim Pants',
            style: TextFontStyle.textStyle7PoppinsUrbanistB5B5B5.copyWith(
                fontSize: 14.sp,
                color: Colors.white),
          ),
           UIHelper.horizontalSpace(5.w),
           Image.asset(AssetsIcons.dropIcons,
              color: AppColors.cFFFFFF, height: 18),
        ],
      ),
    );
  }
}
