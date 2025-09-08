import 'package:flutter/material.dart';

class StatsGdg extends StatelessWidget {
  const StatsGdg({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        StatInfo(
          name: 'Ciudad de Ica, Perú',
          icon: Icons.location_on_outlined,
          iconColor: Color(0xffFF2E2E),
        ),
        StatInfo(
          name: '+1000 miembros',
          icon: Icons.people_outlined,
          iconColor: Color(0xff005EFF),
        ),
        StatInfo(
          name: '+10 años activos',
          icon: Icons.location_on_outlined,
          iconColor: Color(0xffF9BB04),
        ),
      ],
    );
  }
}

class StatInfo extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color iconColor;

  const StatInfo({
    super.key,
    required this.name,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 16),
        Text(name, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
