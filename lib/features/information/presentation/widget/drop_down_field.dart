import 'package:bal2de_app/constants/app_assets/assets_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget dropdownField({
  required BuildContext context,
  required String hint,
  required List<String> items,
  required String? value,
  required Function(String) onChanged,
}) {
  return GestureDetector(
    onTap: () {
      _showDropdownPopup(
        context: context,
        items: items,
        onChanged: onChanged,
      );
    },
    child: Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 52.h,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value ?? hint,
              style: TextStyle(
                color: value == null
                    ? Colors.white.withOpacity(0.6)
                    : Colors.white,
                fontSize: 14.sp,
                decoration: TextDecoration.none,
              ),
            ),
          ),
          Image.asset(
            AssetsIcons.dropIcons,
            height: 18.h,
            color: Colors.white.withOpacity(0.6),
          ),
        ],
      ),
    ),
  );
}

void _showDropdownPopup({
  required BuildContext context,
  required List<String> items,
  required Function(String) onChanged,
}) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.6),
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.black.withOpacity(0.9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 320.h,
          ),
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: items.length,
            shrinkWrap: true,
            separatorBuilder: (_, __) =>
                Divider(color: Colors.white.withOpacity(0.1)),
            itemBuilder: (_, index) {
              return InkWell(
                onTap: () {
                  Navigator.pop(context);
                  onChanged(items[index]);
                },
                child: Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
                  child: Text(
                    items[index],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

