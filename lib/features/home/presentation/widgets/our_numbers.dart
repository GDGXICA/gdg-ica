import 'package:flutter/material.dart';
import 'package:gdg_ica/features/home/models/our_numbers_stats.dart';

class OurNumbers extends StatelessWidget {
  final bool? title;
  final List<OurNumbersStats> stats;

  const OurNumbers({super.key, this.title = true, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title == true)
          Text(
            'Nuestros números',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        SizedBox(height: 10),
        SizedBox(
          height: 55,
          width: double.infinity,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 30,
              children: stats.map((stat) {
                return _InfoStat(
                  numero: stat.numero,
                  name: stat.name,
                  color: stat.color,
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoStat extends StatelessWidget {
  final String numero;
  final String name;
  final Color? color;

  const _InfoStat({required this.numero, required this.name, Color? color})
    : color = color ?? const Color(0xff005EFF);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 66,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            numero,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            name,
            softWrap: true,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
