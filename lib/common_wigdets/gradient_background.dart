import 'package:bal2de_app/constants/app_assets/assets_image.dart';
import 'package:flutter/material.dart';

class CommonBackground extends StatelessWidget {
  final Widget child;
  final bool enableOverlay;

  const CommonBackground({
    super.key,
    required this.child,
    this.enableOverlay = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          /// 🔹 Background Image
          Positioned.fill(
            child: Image.asset(
              AssetsImages.backgroundImage,
              fit: BoxFit.cover,
            ),
          ),

          /// 🔹 Optional Dark Overlay
          if (enableOverlay)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.15),
              ),
            ),

          /// 🔹 Screen Content
          Positioned.fill(
            child: child,
          ),
        ],
      ),
    );
  }
}
