import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gdg_ica/core/constants/app_images.dart';
import 'package:url_launcher/url_launcher.dart';

class CardOrganizer extends StatelessWidget {
  final String name;
  final String image;
  final String profesion;
  final String ocupacion;
  final String memberSince;
  final List<String> responsabilities;
  final List<String> tecnologies;
  final String urlInstagram;
  final String urlLinkedin;

  const CardOrganizer({
    super.key,
    required this.name,
    required this.profesion,
    required this.ocupacion,
    required this.memberSince,
    required this.urlInstagram,
    required this.urlLinkedin,
    required this.image,
    required this.responsabilities,
    required this.tecnologies,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isDarkTheme == Brightness.light
            ? Colors.white
            : Color(0xff323232),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(blurRadius: 1, color: Colors.grey)],
      ),
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: Image.asset(image, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                //Name and profesion
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: isDarkTheme == Brightness.light
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
                Text(
                  profesion,
                  style: TextStyle(
                    color: Color(0xff005EFF),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 5),

                // Cargo o ocupacion
                Row(
                  spacing: 5,
                  children: [
                    SvgPicture.asset(AppImages.ocupacion),
                    Expanded(
                      child: Text(
                        ocupacion,
                        style: TextStyle(fontSize: 13),
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  spacing: 5,
                  children: [
                    SvgPicture.asset(AppImages.member),
                    Text(memberSince, style: TextStyle(fontSize: 13)),
                  ],
                ),
                SizedBox(height: 5),

                // Responsabilities
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Responsabilidades:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '◉ ${responsabilities[0]}',
                      style: TextStyle(fontSize: 11),
                    ),

                    Text(
                      '◉ ${responsabilities[1]}',
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                // Tecnologies
                Row(
                  spacing: 10,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffD4E1FD).withAlpha(235),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tecnologies[0],
                        style: TextStyle(
                          color: Color(0xff021C51),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffD4E1FD).withAlpha(235),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tecnologies[1],
                        style: TextStyle(
                          color: Color(0xff021C51),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Social Media
                Row(
                  spacing: 10,
                  children: [
                    GestureDetector(
                      onTap: () {
                        launchUrl(Uri.parse(urlInstagram));
                      },
                      child: SvgPicture.asset(
                        AppImages.instagram,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          isDarkTheme == Brightness.light
                              ? Colors.black
                              : Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        launchUrl(Uri.parse(urlLinkedin));
                      },
                      child: SvgPicture.asset(
                        AppImages.linkedin,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          isDarkTheme == Brightness.light
                              ? Colors.black
                              : Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
