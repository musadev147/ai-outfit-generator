// import 'package:bal2de_app/common_wigdets/pop-Up.dart';
// import 'package:bal2de_app/constants/app_assets/assets_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../constants/app_colors.dart';
//
// import '../../../constants/app_colors.dart';
// import '../../../constants/text_font_style.dart';
//
// class CameraScreen extends StatelessWidget {
//   const CameraScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               AssetsImages.onbodaring1,
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           Positioned.fill(
//             child: Container(
//               color: Colors.black.withOpacity(0.15),
//             ),
//           ),
//
//           Positioned(
//             top: 50.h,
//             left: 20.w,
//             child: _closeButton(context),
//           ),
//
//           Positioned.fill(
//             child: _cameraFrame(),
//           ),
//
//           Positioned(
//             bottom: 60.h,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: _captureButton(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _closeButton(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         showCleanConfirmDialog(
//           context,
//           onYes: () {
//             Navigator.pop(context);
//             Navigator.pop(context);
//           },
//           onNo: () {
//             Navigator.pop(context);
//           },
//         );
//       },
//       child: Container(
//         width: 44.w,
//         height: 44.w,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.15),
//           borderRadius: BorderRadius.circular(14.r),
//         ),
//         child: const Icon(
//           Icons.close,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
//
//
//   Widget _cameraFrame() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 120.h),
//       child: Stack(
//         children: [
//           _corner(top: 0, left: 0),
//           _corner(top: 0, right: 0),
//           _corner(bottom: 0, left: 0),
//           _corner(bottom: 0, right: 0),
//         ],
//       ),
//     );
//   }
//
//   Widget _corner({
//     double? top,
//     double? bottom,
//     double? left,
//     double? right,
//   }) {
//     return Positioned(
//       top: top,
//       bottom: bottom,
//       left: left,
//       right: right,
//       child: Container(
//         width: 30.w,
//         height: 30.w,
//         decoration: BoxDecoration(
//           border: Border(
//             top: top != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
//             left: left != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
//             right: right != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
//             bottom: bottom != null ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _captureButton() {
//     return Container(
//       width: 74.w,
//       height: 74.w,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: LinearGradient(
//           colors: [
//             AppColors.c8BC24C,
//             AppColors.c8BC24C,
//           ],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.c8BC24C.withOpacity(0.9),
//             blurRadius: 30,
//             spreadRadius: 4,
//           ),
//         ],
//       ),
//       child: Center(
//         child: Text(
//           'Curate',
//           style: TextFontStyle.textStyle11Roboto4000cFF8717.copyWith(
//             color: Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }
//


import 'package:bal2de_app/features/product_details/presentation/product_details_screen.dart';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../common_wigdets/pop-Up.dart';
import '../../../main.dart';
import '../../information/presentation/information_screen.dart';

class CustomCameraScreen extends StatefulWidget {
  const CustomCameraScreen({super.key});

  @override
  State<CustomCameraScreen> createState() => _CustomCameraScreenState();
}

class _CustomCameraScreenState extends State<CustomCameraScreen> {
  late CameraController controller;

  @override
  void initState() {
    super.initState();
    controller = CameraController(
      cameras[1], // front camera
      ResolutionPreset.high,
    );

    controller.initialize().then((_) {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> takePicture() async {
    if (!controller.value.isInitialized) return;

    try {
      final image = await controller.takePicture();

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TakeSomeInformationScreen(),
        ),
      );
    } catch (e) {
      print("Error capturing image: $e");
    }
  }


  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: Stack(
        children: [

          SizedBox.expand(
            child: CameraPreview(controller),
          ),

          Container(
            color: Colors.black.withOpacity(0.2),
          ),

          SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.close, color: Colors.white),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(55),
                  child: Stack(
                    children: [
                      _corner(top: true, left: true),
                      _corner(top: true, left: false),
                      _corner(top: false, left: true),
                      _corner(top: false, left: false),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 60,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        showCleanConfirmDialog(
                          context,
                          onYes: () {
                           TakeSomeInformationScreen();
                          },
                          onNo: () {
                            print("No pressed");
                          },
                        );
                      },
                      child: Container(
                        height: 85,
                        width: 85,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const RadialGradient(
                            colors: [
                              Color(0xFFB4FF5C),
                              Color(0xFF5DAE2E),
                            ],
                          ),
                        ),
                        child: const Center(child: Text("Click")),
                      ),
                    ),

                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner({required bool top, required bool left}) {
    return Positioned(
      top: top ? 0 : null,
      bottom: top ? null : 0,
      left: left ? 0 : null,
      right: left ? null : 0,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          border: Border(
            top: top
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            bottom: !top
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            left: left
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            right: !left
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
