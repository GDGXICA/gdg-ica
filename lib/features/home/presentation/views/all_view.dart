import 'package:flutter/material.dart';
import 'package:gdg_ica/features/home/models/our_numbers_stats.dart';
import 'package:gdg_ica/features/home/presentation/widgets/widgets.dart';
import 'package:go_router/go_router.dart';

class AllView extends StatelessWidget {
  final TabController tabController;

  const AllView({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final List<OurNumbersStats> stats = [
      OurNumbersStats(numero: '+1000', name: 'Miembros activos'),
      OurNumbersStats(numero: '+50', name: 'Eventos', color: Color(0xffEF4444)),
      OurNumbersStats(
        numero: '+25',
        name: 'Speakers',
        color: Color(0xffFFD427),
      ),
      OurNumbersStats(
        numero: '+5',
        name: 'Años activos',
        color: Color(0xff24CD38),
      ),
    ];

    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            SizedBox(height: 10),

            PortadaWidget(),

            SizedBox(height: 10),

            SectionName(
              title: 'Eventos',
              onPressed: () {
                tabController.animateTo(2);
              },
            ),
            EventsCard(),

            SizedBox(height: 10),

            SectionName(
              title: 'Organizers',
              onPressed: () {
                final shell = StatefulNavigationShell.of(context);

                // Navega al tab "Equipo" (índice 1)
                shell.goBranch(1);
              },
            ),
            Organizers(),

            SectionName(
              title: 'Patrocinadores',
              onPressed: () {
                tabController.animateTo(3);
              },
            ),
            PatrocinadorCard(),

            OurNumbers(stats: stats),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
