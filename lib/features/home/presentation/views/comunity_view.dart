import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/features/home/presentation/widgets/widgets.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';
import 'package:url_launcher/url_launcher.dart';

class ComunityView extends StatelessWidget {
  const ComunityView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          spacing: 10,
          children: [
            AboutSection(
              title: 'Somos GDG',
              description:
                  'Una comunidad vibrante de desarrolladores unidos por la pasión de crear, aprender y compartir conocimiento sobre las tecnologías de Google. Desde 2015, hemos sido el punto de encuentro para desarrolladores de todos los niveles',
              colors: [Color(0xffFF2E2E), Color(0xff005EFF)],
            ),

            StatsGdg(),

            SizedBox(height: 5),

            SectionName(title: 'Detalles de ser GDG'),

            CustomAccordion(
              title: 'Requisitos para unirte a la comunidad',
              icon: Icons.assignment,
              color: [Color(0xffEFBC58), Color(0xffE19603)],
              details: [
                "Tener iniciativa y muchas ganas de impulsar las tecnologías en especial la de Google, a nivel local, nacional y mundial.",
                "Respetar las normas de conducta de Google.",
                "No hay límite de edad, nivel educativo, género, religión, etc. Todos son bienvenidos. <3",
              ],
            ),

            CustomAccordion(
              icon: FontAwesomeIcons.gift,
              title: 'Beneficios de ser GDG',
              color: [Color(0xff24CD38), Color(0xff0C9D58)],
              details: [
                "Hacer NETWORKING para aumentar tu red de contactos.",
                "Mejorar tus HABILIDADES BLANDAS.",
                "BENEFICIOS EXCLUSIVOS por parte de Google.",
              ],
            ),

            SectionName(title: 'Nuestras Áreas:'),
            OurAreas(),

            WantToBe(
              title: '¿Quieres  ser parte de nuestra historia?',
              description:
                  'Únete a nuestra comunidad y ayúdanos a escribir el siguiente capítulo de GDG. Juntos podemos crear un impacto aún mayor en el mundo del desarrollo.',
              buttonName: 'Únete a la comunidad',
              icon: Icons.code,
              url: AppConfig.instance.joinComunityUrl,
            ),

            SizedBox(height: 5),

            _MoreInformation(),
          ],
        ),
      ),
    );
  }
}

class _MoreInformation extends StatelessWidget {
  const _MoreInformation();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionName(title: 'Más información'),
        Text.rich(
          TextSpan(
            text: 'Para mayor información visita nuestra página web: ',
            children: [
              TextSpan(
                text: 'Haz Click aquí',
                style: TextStyle(
                  color: Color(0xff005EFF),
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    launchUrl(Uri.parse(AppConfig.instance.webGgdIcaUrl));
                  },
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Text.rich(
          TextSpan(
            text:
                'Y no olvides de visitarnos en nuestras redes sociales (Facebook, Instagram y LinkedIn) como ',
            children: [
              TextSpan(
                text: 'GDG ICA.',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
