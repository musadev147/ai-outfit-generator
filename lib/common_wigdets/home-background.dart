import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:flutter/material.dart';

class HomeBackground extends StatelessWidget {
  final Widget child;
  final bool enableOverlay;

  const HomeBackground({
    super.key,
    required this.child,
    this.enableOverlay = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AssetsImages.HomeScreenImage,
              fit: BoxFit.cover,
            ),
          ),

          if (enableOverlay)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.15),
              ),
            ),

          Positioned.fill(
            child: child,
          ),
        ],
      ),
    );
  }
}
