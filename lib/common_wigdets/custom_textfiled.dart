import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../constants/text_font_style.dart';
import '../helpers/ui_helpers.dart';

class CommonTextFormField extends StatefulWidget {
  final String label;
  final FocusNode? focusNode;
  final String hintText;
  final bool obscureText; // if externally controlled
  final bool isPassword; // for internal password visibility toggle
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onFieldSubmitted;
  final int? maxLines;
  final int? maxLength;
  final bool readOnly;
  final TextAlign textAlign;
  final VoidCallback? onTap;

  const CommonTextFormField({
    super.key,
    required this.label,
    this.focusNode,
    required this.hintText,
    this.textAlign = TextAlign.start,
    this.obscureText = false,
    this.isPassword = false,
    this.controller,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onFieldSubmitted,
    this.maxLines = 1,
    this.maxLength,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<CommonTextFormField> createState() => _CommonTextFormFieldState();
}

class _CommonTextFormFieldState extends State<CommonTextFormField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  void _toggleVisibility() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  void didUpdateWidget(CommonTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // In case the parent updates the obscureText state externally
    if (oldWidget.obscureText != widget.obscureText && !widget.isPassword) {
      _isObscured = widget.obscureText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextFontStyle.textStyle18PoppinsW500.copyWith(
            color: Colors.white,
          ),
        ),
        UIHelper.verticalSpace(8.h),
        TextFormField(
          focusNode: widget.focusNode,
          textAlign: widget.textAlign,
          controller: widget.controller,
          obscureText: widget.isPassword ? _isObscured : widget.obscureText,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          onFieldSubmitted: widget.onFieldSubmitted,
          maxLines: 1,
          maxLength: widget.maxLength,
          readOnly: widget.readOnly,
          onTap: widget.onTap,

          /// ✅ TEXT COLOR
          style: TextFontStyle.textStyle18PoppinsW500.copyWith(
            color: Colors.white,
          ),

          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.h,
              horizontal: 16.w,
            ),
            hintText: widget.hintText,
            fillColor: AppColors.c1F1731,
            filled: true,
            hintStyle: TextFontStyle.textStyle18PoppinsW500.copyWith(
              color: Colors.white.withValues(alpha: 0.40),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide.none,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon ??
                (widget.isPassword
                    ? IconButton(
                  icon: Icon(
                    _isObscured
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.white.withValues(alpha: 0.60),
                  ),
                  onPressed: _toggleVisibility,
                )
                    : null),
          ),
        ),
      ],
    );
  }
}
