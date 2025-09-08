import 'package:flutter/material.dart';
import 'package:gdg_ica/core/constants/app_images.dart';

class OurAreas extends StatelessWidget {
  const OurAreas({super.key});

  @override
  Widget build(BuildContext context) {
    final areas = [
      {
        'name': 'Marketing, Diseño y Redes Sociales',
        'image': AppImages.areaRedes,
      },
      {'name': 'Desarrollo Web y Móvil', 'image': AppImages.areaDesarrollo},
    ];

    final isDarkTheme = Theme.of(context).brightness;

    return SizedBox(
      height: 110,
      child: ListView.builder(
        itemCount: 2,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final area = areas[index];
          return Container(
            margin: EdgeInsets.only(right: 10, bottom: 10),
            width: 168,
            decoration: BoxDecoration(
              color: isDarkTheme == Brightness.light
                  ? Colors.white
                  : Color(0xff282828),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 2),
                ),
              ],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 5,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomLeft: Radius.circular(10),
                  ),
                  child: Image.asset(
                    area['image']!,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Text(
                    area['name']!,
                    softWrap: true,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
