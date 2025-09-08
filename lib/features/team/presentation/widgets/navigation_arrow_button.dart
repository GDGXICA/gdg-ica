import 'package:flutter/material.dart';

class NavigationArrowButton extends StatelessWidget {
  final bool isLeft;

  const NavigationArrowButton({super.key, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 1)],
      ),
      child:  Center(
        child: Icon(
          isLeft ? Icons.chevron_left : Icons.chevron_right,
          color: Color(0xff005EFF),
          size: 35,
        ),
      ),
    );
  }
}