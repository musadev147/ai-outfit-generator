import 'package:bal2de_app/common_wigdets/customButton.dart';
import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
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
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  String? shoeSize;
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
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(),
              UIHelper.verticalSpace(24.h),
              inputField(
                hint: 'Date of birth',
                icon: AssetsIcons.calenderIcons,
                keyboardType: TextInputType.number,
              ),
              inputField(
                hint: 'Height',
                icon: AssetsIcons.heightIcons,
                keyboardType: TextInputType.number,
              ),
            dropdownField(
              hint: 'Shoe size',
              items: ['38', '39', '40', '41', '42'],
              value: shoeSize,
              onChanged: (v) {
                setState(() {
                  shoeSize = v;
                });
              }, context: context,
            ),

          dropdownField(
            context: context,
            hint: 'Event Categories',
            items: eventCategories,
            value: eventCategory,
            onChanged: (v) {
              setState(() {
                eventCategory = v;
              });
            },
          ),
              // dropdownField('Event Categories'),
              inputField(
                hint: 'Location',
                icon: AssetsIcons.locationIcons,
                keyboardType: TextInputType.number,
              ),
              descriptionField(),
              const Spacer(),
              customButton(text: "Proceed", onTap: (){
                Get.to(()=>OutfitPreviewScreen());
              }),
              UIHelper.verticalSpace(30.h),
            ],
          ),
        ),
      ),
    );
  }
}
