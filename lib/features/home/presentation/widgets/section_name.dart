import 'package:flutter/material.dart';

class SectionName extends StatelessWidget {
  final String title;
  final void Function()? onPressed;

  const SectionName({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        Spacer(),
        if (onPressed != null)
          TextButton(
            onPressed: onPressed,
            child: Text(
              'Ver más',
              style: TextStyle(fontSize: 15, color: Color(0xff005EFF)),
            ),
          ),
      ],
    );
  }
}
