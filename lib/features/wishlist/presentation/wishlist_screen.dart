import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/text_font_style.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        return false; // prevents default pop
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF0C1600),
                const Color(0xFF0C1600)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [

                  UIHelper.verticalSpace(10.h),
                  Row(
                    children: [
                      _topButton(
                        AssetsIcons.appbarIcons,
                        onTap: () {
                          Get.back();
                        },
                      ),

                      Expanded(
                        child: Center(
                          child: Text(
                            "Wishlist",
                            style: TextFontStyle.textStyle20PoppinsW400.copyWith(
                              color: Colors.white,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      _topButton(AssetsIcons.loveIcons, isHeart: true,),
                    ],
                  ),

                  UIHelper.verticalSpace(20.h),
                  Expanded(
                    child: GridView.builder(
                      itemCount: products.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.75,
                      ),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return _productCard(product);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Top Buttons
  Widget _topButton(
      String iconPath, {
        bool isHeart = false,
        VoidCallback? onTap, // nullable
      }) {
    return GestureDetector(
      onTap: onTap, // if null → nothing happens
      child: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Image.asset(
            iconPath,
            height: 22,
            width: 22,
            color: isHeart ? Colors.greenAccent : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _productCard(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: AssetImage(product.image),
              fit: BoxFit.cover,
            ),
          ),
        ),

        UIHelper.verticalSpace(10.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              product.name,
              style:  TextFontStyle.textStyle20PoppinsW400.copyWith(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
            Text(
              "\$${product.price}",
              style: TextFontStyle.textStyle20PoppinsW400.copyWith(
                color: Colors.white70,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class Product {
  final String name;
  final String price;
  final String image;

  Product({
    required this.name,
    required this.price,
    required this.image,
  });
}

final List<Product> products = [
  Product(name: "Denim Pants", price: "123.00", image: AssetsImages.dressimage3),
  Product(name: "Denim Pants", price: "123.00", image: AssetsImages.dressimage3),
  Product(name: "Shirt", price: "123.00", image: AssetsImages.dressimage3),
  Product(name: "Shirt", price: "123.00", image:AssetsImages.dressimage3),
  Product(name: "Panjabi", price: "123.00", image: AssetsImages.dressimage3),
  Product(name: "Panjabi", price: "123.00", image: AssetsImages.dressimage3),
];
