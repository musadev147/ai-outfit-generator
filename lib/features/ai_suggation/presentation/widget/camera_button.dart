import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CameraButtonExample extends StatefulWidget {
  const CameraButtonExample({super.key});

  @override
  State<CameraButtonExample> createState() => _CameraButtonExampleState();
}

class _CameraButtonExampleState extends State<CameraButtonExample> {
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  /// Circle button
  Widget _circleButton(String icon) {
    return InkWell(
      onTap: () async {
        // Open camera
        final XFile? file = await _picker.pickImage(source: ImageSource.camera);
        if (file != null) {
          setState(() {
            _imageFile = File(file.path);
          });
        }
      },
      child: Container(
        padding: EdgeInsets.all(8.w),
        width: 42.w,
        height: 42.w,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _circleButton('assets/icons/camera.png'), // Replace with your camera icon
        const SizedBox(height: 20),
        if (_imageFile != null)
          Image.file(_imageFile!, width: 150, height: 150, fit: BoxFit.cover),
      ],
    );
  }
}
