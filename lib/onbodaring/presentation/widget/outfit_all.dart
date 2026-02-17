import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'onbodaring_screen_tow.dart';

class OutfitAll extends StatefulWidget {
  final ValueChanged<int> onChanged;

  const OutfitAll({
    super.key,
    required this.onChanged,
  });

  @override
  State<OutfitAll> createState() => _OutfitAllState();
}

class _OutfitAllState extends State<OutfitAll> {
  int currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: outfitImages.length,
      options: CarouselOptions(
        height: 100.h,
        viewportFraction: 0.15,
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        enlargeStrategy: CenterPageEnlargeStrategy.scale,
        onPageChanged: (index, reason) {
          setState(() => currentIndex = index);
          widget.onChanged(index);
        },
      ),
      itemBuilder: (context, index, realIndex) {
        final isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: EdgeInsets.all(6.r),
          margin: EdgeInsets.symmetric(vertical: isActive ? 0 : 14.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: isActive
                ? [
              const BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
              )
            ]
                : [],
          ),
          child: Image.asset(
            outfitImages[index],
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }
}
