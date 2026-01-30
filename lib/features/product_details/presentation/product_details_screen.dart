import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:bal2de_app/onbodaring/presentation/widget/outfit_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/text_font_style.dart';
import '../../../onbodaring/presentation/widget/outfit_carasole.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    _iconButton(AssetsIcons.appbarIcons),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Product Details',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    UIHelper.horizontalSpace(40.w),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24.r),
                      child: Image.asset(
                        AssetsImages.dressimage3,
                        height: 360.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 12.w,
                      top: 20.h,
                      child: Column(
                        children: [
                          _colorDot(Colors.black),
                          _colorDot(const Color(0xff1E3A8A)),
                          _colorDot(const Color(0xff6B4E16)),
                        ],
                      ),
                    ),
                    Positioned(
                      right: -30.w,
                      top: 0,
                      bottom: 0,
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: Text(
                          'Color',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(24.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  "Why It's Perfect :",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              UIHelper.verticalSpace(12.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Baggy Pants Offer ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                        TextSpan(
                          text:
                          "A Relaxed Fit That Prioritizes Comfort Without Compromising Style. "
                              "Made With Breathable Fabric, They Allow Easy Movement And Keep You Comfortable ...",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14.sp,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),


              UIHelper.verticalSpace(24.h),
              OutfitCarousel(),

              UIHelper.verticalSpace(28.h),
             Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  "Easy To Find On :",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    _StoreItem(
                        image: AssetsImages.amazonImage,
                        text: 'Amazon.Com'),
                    _StoreItem(
                        image: AssetsImages.ebayImage,
                        text: 'Etsy.Com'),
                    _StoreItem(
                        image: AssetsImages.etsyImage,
                        text: 'Ebay.Com'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _iconButton(String icon) {
    return InkWell(
      onTap: Get.back,
      child: Container(
        padding: EdgeInsets.all(8),
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Image.asset(icon, color: Colors.white,height: 20.h,),
      ),
    );
  }

  Widget _colorDot(Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      width: 18.w,
      height: 18.w,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1),
      ),
    );
  }
}

class _StoreItem extends StatelessWidget {
  final String image;
  final String text;

  const _StoreItem({required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 90.w,
          height: 90.w,
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Image.asset(image,fit: BoxFit.cover,),
        ),
        UIHelper.verticalSpace(8.h),
        Text(
          text,
          style: TextFontStyle.textStyle7PoppinsUrbanistB5B5B5.copyWith(
            color: Colors.white,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
