import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/features/home/models/our_numbers_stats.dart';
import 'package:gdg_ica/features/home/presentation/widgets/widgets.dart';
import 'package:gdg_ica/core/constants/app_images.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';
import 'package:url_launcher/url_launcher.dart';

class PatrocinadorView extends StatelessWidget {
  const PatrocinadorView({super.key});

  @override
  Widget build(BuildContext context) {
    // Nuestros Numeros
    final List<OurNumbersStats> stats = [
      OurNumbersStats(numero: '+15', name: 'Patrocinadores'),
      OurNumbersStats(
        numero: '+35k',
        name: 'Apoyo económico',
        color: Color(0xffEF4444),
      ),
      OurNumbersStats(
        numero: '+25%',
        name: 'Eventos patrocinados',
        color: Color(0xffFFD427),
      ),
      OurNumbersStats(
        numero: '+5000',
        name: 'Devs alcanzados',
        color: Color(0xff24CD38),
      ),
    ];

    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          spacing: 10,
          children: [
            // Nuestros Patrocinadores
            AboutSection(
              title: 'Nuestros Patrocinadores',
              description:
                  'Agradecemos profundamente a las empresas y organizaciones que hacen posible nuestra misión de democratizar el acceso al conocimiento tecnológico. Su apoyo transforma vidas y construye el futuro digital.',
              colors: [Color(0xff24CD38), Color(0xffEFBC58)],
            ),

            // Numbers
            OurNumbers(stats: stats),

            // Carrousel
            SizedBox(
              height: 440,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return _CardPatrocinador(
                    image: 'assets/images/logo_google.png',
                    name: 'Google',
                    category: 'Tecnología',
                    description:
                        'Google respalda a los GDG con recursos y capacitación para impulsar el aprendizaje y la innovación en comunidades tecnológicas locales.',
                    badge: 'Platinium',
                    howManyEvents: '25 eventos patrocinados',
                    patrocinadorSince: 'Patrocinador desde el 2019',
                    urlWeb: 'https://www.github.com',
                  );
                },
              ),
            ),
            Row(
              spacing: 5,
              children: [
                SvgPicture.asset(AppImages.hands, height: 20),
                Text('7 Patrocinadores'),
              ],
            ),
            SizedBox(height: 10),

            // Card gradient
            WantToBe(
              title: '¿Quieres  ser nuestro próximo patrocinador?',
              description:
                  'Únete a las empresas líderes que apuestan por el crecimiento del ecosistema tecnológico. Juntos, crearemos un futuro prometedor.',
              buttonName: 'Quiero ser patrocinador',
              icon: FontAwesomeIcons.handshake,
              url: AppConfig.instance.joinPatrocinadorUrl,
            ),
          ],
        ),
      ),
    );
  }
}

class _CardPatrocinador extends StatelessWidget {
  final String image;
  final String name;
  final String category;
  final String description;
  final String badge;
  final String howManyEvents;
  final String patrocinadorSince;
  final String urlWeb;

  const _CardPatrocinador({
    required this.image,
    required this.name,
    required this.category,
    required this.description,
    required this.badge,
    required this.howManyEvents,
    required this.patrocinadorSince,
    required this.urlWeb,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return Container(
      margin: EdgeInsets.only(right: 20),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: 215,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xff0E3EB8), width: 1),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Color(0xff0E3EB8), blurRadius: 1)],
        color: isDarkTheme == Brightness.dark
            ? Color(0xff323232)
            : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image),
          Text(
            name,
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          Text(
            category,
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 12, color: Color(0xff005EFF)),
          ),
          SizedBox(height: 5),
          Text(
            description,
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 11),
          ),
          SizedBox(height: 10),
          Row(
            spacing: 5,
            children: [
              SvgPicture.asset(AppImages.badge, height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Color(0xff0E3EB8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            spacing: 5,
            children: [
              SvgPicture.asset(AppImages.hands, height: 20),
              Text(howManyEvents, style: TextStyle(fontSize: 11)),
            ],
          ),
          Row(
            spacing: 5,
            children: [
              SvgPicture.asset(AppImages.certificate, height: 20),
              Text(patrocinadorSince, style: TextStyle(fontSize: 11)),
            ],
          ),
          SizedBox(height: 5),
          InkWell(
            onTap: () {
              launchUrl(Uri.parse(urlWeb));
            },
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Color(0xff0E3EB8),
              ),
              child: Center(
                child: Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppImages.network, height: 20),
                    Text(
                      'Ir a la página web',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
