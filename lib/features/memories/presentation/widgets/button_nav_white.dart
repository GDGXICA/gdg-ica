import 'package:flutter/material.dart';

class ButtonNavWhite extends StatelessWidget {
  final bool isLeft;

  const ButtonNavWhite({super.key, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white, width: 3),
      ),
      child: Center(
        child: Icon(
          isLeft ? Icons.chevron_left : Icons.chevron_right,
          color: Color(0xffFDFDFD),
          size: 35,
        ),
      ),
    );
  }
}