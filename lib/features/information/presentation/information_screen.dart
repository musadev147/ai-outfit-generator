import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:bal2de_app/constants/app_colors.dart';
import 'package:bal2de_app/features/information/presentation/widget/description_field.dart';
import 'package:bal2de_app/features/information/presentation/widget/drop_down_field.dart';
import 'package:bal2de_app/features/information/presentation/widget/header.dart';
import 'package:bal2de_app/features/information/presentation/widget/inputField.dart';
import 'package:bal2de_app/features/information/presentation/widget/proceed_button.dart';
import 'package:bal2de_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../ai_suggation/presentation/ai_suggation_preview_screen.dart';
class TakeSomeInformationScreen extends StatefulWidget {
  const TakeSomeInformationScreen({super.key});

  @override
  State<TakeSomeInformationScreen> createState() => _TakeSomeInformationScreenState();
}

class _TakeSomeInformationScreenState extends State<TakeSomeInformationScreen> {
  String? shoeSize;
  String? Body;
  String? gender;
  String? eventCategory;

  final List<String> eventCategories = [
    'Fashion Show',
    'Photoshoot',
    'Runway',
    'Brand Promotion',
    'Commercial Ad',
    'Music Video',
    'Film / Movie',
    'TVC',
    'Social Media Campaign',
    'Exhibition',
    'Corporate Event',
    'Wedding Event',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor:Color(0xFF8BC24C).withOpacity(0.05),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(),
              UIHelper.verticalSpace(24.h),

              dropdownField(
                hint: 'Gender',
                items: ['Male','Female','Other'],
                value: gender,
                onChanged: (v) {
                  setState(() {
                    gender = v;
                  });
                },
                context: context,
              ),
              inputField(
                hint: 'Weight',
                icon: AssetsIcons.calenderIcons,
                keyboardType: TextInputType.number,
              ),
              UIHelper.verticalSpace(12.h),
              inputField(
                hint: 'Bust / Chest',
                icon: AssetsIcons.heightIcons,
                keyboardType: TextInputType.number,
              ),
              UIHelper.verticalSpace(12.h),

              dropdownField(
                hint: 'Body Type',
                items: ['Slim', 'Lean', 'Average', 'Athletic / Fit','Curvy','Plus size'],
                value: Body,
                onChanged: (v) {
                  setState(() {
                    Body = v;
                  });
                },
                context: context,
              ),

              UIHelper.verticalSpace(12.h),
              dropdownField(
                hint: 'Shoe size',
                items: ['38', '39', '40', '41', '42'],
                value: shoeSize,
                onChanged: (v) {
                  setState(() {
                    shoeSize = v;
                  });
                },
                context: context,
              ),

              UIHelper.verticalSpace(12.h),
              dropdownField(
                hint: 'Event Categories',
                items: eventCategories,
                value: eventCategory,
                onChanged: (v) {
                  setState(() {
                    eventCategory = v;
                  });
                },
                context: context,
              ),
              UIHelper.verticalSpace(12.h),
              inputField(
                hint: 'Location',
                icon: AssetsIcons.locationIcons,
                keyboardType: TextInputType.text,
              ),
              UIHelper.verticalSpace(12.h),
              inputDescription(),
              UIHelper.verticalSpace(20.h),
              customButton(
                text: "Proceed",
                onTap: () {
                  Get.to(() => OutfitPreviewScreen());
                },
              ),
              UIHelper.verticalSpace(30.h),
            ],
          ),
        ),
      ),
    );
  }
}
