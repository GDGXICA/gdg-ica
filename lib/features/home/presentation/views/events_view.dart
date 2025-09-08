import 'package:flutter/material.dart';
import 'package:gdg_ica/features/home/models/our_numbers_stats.dart';
import 'package:gdg_ica/features/home/presentation/widgets/widgets.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';

class EventsView extends StatelessWidget {
  const EventsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<OurNumbersStats> stats = [
      OurNumbersStats(numero: '+12', name: 'Eventos Realizados'),
      OurNumbersStats(
        numero: '+2000',
        name: 'Asistentes Totales',
        color: Color(0xffEF4444),
      ),
      OurNumbersStats(
        numero: '+45',
        name: 'Speakers Invitados',
        color: Color(0xffFFD427),
      ),
      OurNumbersStats(
        numero: '100%',
        name: 'Gratuito',
        color: Color(0xff24CD38),
      ),
    ];

    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),

      child: Padding(
        padding: EdgeInsetsGeometry.all(14),
        child: Column(
          spacing: 10,
          children: [
            AboutSection(
              title: 'Nuestros Eventos',
              description:
                  'Una comunidad vibrante de desarrolladores unidos por la pasión de crear, aprender y compartir conocimiento sobre las tecnologías de Google. Desde 2019, hemos sido el punto de encuentro para desarrolladores de todos los niveles.',
              colors: [Color(0xff005EFF), Color(0xff16A34A)],
            ),
            OurNumbers(title: false, stats: stats),
            SizedBox(height: 5),
            SectionName(title: 'Próximos Eventos'),
            EventCard(
              image: 'assets/images/powerbi.png',
              gradientButton: [Color(0xffE0A310), Color(0xffF2CC3F)],
            ),
            SizedBox(height: 10),

            SectionName(title: 'Últimos Eventos'),

            Text(
              'Revive nuestros eventos realizados como comunidad',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),
            EventCard(
              image: 'assets/images/google_cloud.png',
              gradientButton: [Color(0xff2187A4), Color(0xff092A48)],
              isPresencial: true,
            ),
            EventCard(
              image: 'assets/images/google_cloud.png',
              gradientButton: [Color(0xff6EE102), Color(0xff05A2CE)],
              isPresencial: true,
            ),
            EventCard(
              image: 'assets/images/google_cloud.png',
              gradientButton: [Color(0xff005EFF), Color(0xffEF4444)],
              isPresencial: true,
            ),
            _ButtonSeeMore(),
          ],
        ),
      ),
    );
  }
}

class _ButtonSeeMore extends StatelessWidget {
  const _ButtonSeeMore();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Color(0xffE3F2FD),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.translate(
                  offset: Offset(0, 7),
                  child: Icon(
                    Icons.expand_more,
                    color: Color(0xff005EFF),
                    size: 20,
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, -7),
                  child: Icon(
                    Icons.expand_more,
                    color: Color(0xff005EFF),
                    size: 20,
                  ),
                ),
              ],
            ),
            Text(
              'Ver más',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xff005EFF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
