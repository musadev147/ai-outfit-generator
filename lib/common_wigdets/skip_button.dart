import 'package:flutter/material.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x7F404040)),
          boxShadow: const [
            BoxShadow(color: Color(0x0C919191), blurRadius: 10, offset: Offset(-4, 4)),
            BoxShadow(color: Color(0x0A919191), blurRadius: 18, offset: Offset(-7, 17)),
            BoxShadow(color: Color(0x07919191), blurRadius: 24, offset: Offset(-15, 37)),
          ],
        ),
        child: Text(
          "Skip",
          style: TextStyle(
            color: Color(0xFFECECEC),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
