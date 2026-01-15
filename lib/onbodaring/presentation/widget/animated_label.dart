import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedPointerLabel extends StatefulWidget {
  final String text;
  final bool isLeft;
  final Duration delay;
  final double lineWidth;


  const AnimatedPointerLabel({
    super.key,
    required this.text,
    required this.isLeft,
    required this.delay,
  this.lineWidth = 100,
  });

  @override
  State<AnimatedPointerLabel> createState() => _AnimatedPointerLabelState();
}

class _AnimatedPointerLabelState extends State<AnimatedPointerLabel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _lineAnim;
  late Animation<double> _textAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _lineAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _textAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1, curve: Curves.easeOut),
      ),
    );

    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: widget.isLeft
              ? _leftLayout()
              : _rightLayout(),
        );
      },
    );
  }

  List<Widget> _leftLayout() => [
    _dot(),
    SizedBox(width: 6.w),
    _line(),
    SizedBox(width: 6.w),
    _text(),
  ];

  List<Widget> _rightLayout() => [
    _text(),
    SizedBox(width: 6.w),
    _line(),
    SizedBox(width: 6.w),
    _dot(),
  ];

  Widget _line() {
    return Container(
      width: widget.lineWidth.w * _lineAnim.value,
      height: 1,
      color: Colors.white,
    );
  }


  Widget _text() {
    return Opacity(
      opacity: _textAnim.value,
      child: Transform.translate(
        offset: Offset(10 * (1 - _textAnim.value), 0),
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _dot() {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.3),
      ),
      child: Center(
        child: Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

