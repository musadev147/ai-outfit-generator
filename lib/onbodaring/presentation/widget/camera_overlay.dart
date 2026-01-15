import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CameraOverlay extends StatelessWidget {
  const CameraOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _corner(top: 0, left: 0),

        _corner(top: 0, right: 0, rotate: 90),

        _corner(bottom: 0, left: 0, rotate: -90),

        _corner(bottom: 0, right: 0, rotate: 180),

        Align(
          alignment: Alignment.center,
          child: SizedBox(
            height: double.infinity,
            child: CustomPaint(
              painter: _DashedLinePainter(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _corner({
    double? top,
    double? bottom,
    double? left,
    double? right,
    double rotate = 0,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotate * 3.1416 / 180,
        child: SizedBox(
          width: 28.w,
          height: 28.w,
          child: CustomPaint(
            painter: _CornerPainter(),
          ),
        ),
      ),
    );
  }
}
class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dashHeight = 6;
    const dashSpace = 6;

    final paint = Paint()
      ..color = Colors.blueAccent
      ..strokeWidth = 1.2;

    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, startY),
        Offset(size.width / 2, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
