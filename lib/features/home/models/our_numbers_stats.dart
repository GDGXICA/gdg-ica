import 'package:flutter/material.dart';

class OurNumbersStats {
  final String numero;
  final String name;
  final Color color;

  const OurNumbersStats({
    required this.numero,
    required this.name,
    this.color = const Color(0xff005EFF), // valor por defecto
  });
}