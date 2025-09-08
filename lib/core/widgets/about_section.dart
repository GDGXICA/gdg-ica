import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  final String title;
  final String description;
  final List<Color> colors;

  const AboutSection({
    super.key,
    required this.title,
    required this.description,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _GradientText(
          text: title,
          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
          gradient: LinearGradient(colors: colors),
        ),
        Text(
          description,
          style: TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;

  const _GradientText({
    required this.text,
    required this.style,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: style.copyWith(
          color: Colors.white,
        ), // el color base debe ser blanco
      ),
    );
  }
}
