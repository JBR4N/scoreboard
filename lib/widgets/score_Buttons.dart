import 'package:flutter/material.dart';

class ScoreButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const ScoreButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.color = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size.square(60),
        padding: EdgeInsets.zero,
        backgroundColor: color,
        shape: RoundedRectangleBorder(),
      ),
      child: Text(label, style: TextStyle(color: Colors.black)),
    );
  }
}
