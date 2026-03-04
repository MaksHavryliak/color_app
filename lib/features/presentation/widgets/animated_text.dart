import 'package:flutter/material.dart';

class AnimatedText extends StatelessWidget {
  const AnimatedText({
    required this.text,
    required this.fontSize,
    required this.color,
    required this.duration,
    super.key,
    this.fontWeight,
  });

  final String text;

  final double fontSize;

  final Color color;

  final Duration duration;

  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
      duration: duration,
      child: Text(text),
    );
  }
}
