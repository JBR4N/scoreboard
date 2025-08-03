import 'package:flutter/material.dart';

class DigitalText extends StatelessWidget {
  final int text;
  final double fontSize;
  final Color color;

  const DigitalText({
    Key? key,
    required this.text,
    required this.fontSize,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toString(),
      style: TextStyle(
        fontFamily: "Technology", // Make sure the font is added in pubspec.yaml
        fontSize: fontSize,
        height: 1.0,
        color: color,
      ),
    );
  }
}
