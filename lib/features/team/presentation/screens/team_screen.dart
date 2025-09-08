import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
// import 'package:gdg_ica/features/home/models/our_numbers_stats.dart';
import 'package:gdg_ica/features/team/presentation/views/team_views.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AboutSection(
                title: 'Nuestro Equipo',
                description:
                    'Una comunidad vibrante de desarrolladores unidos por la pasión de crear, aprender y compartir conocimiento sobre las tecnologías de Google. Desde 2019, hemos sido el punto de encuentro para desarrolladores de todos los niveles.',
                colors: [Color(0xffEF4444), Color(0xffEFBC58)],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ButtonsTabBar(
                backgroundColor: Color(0xffEF4444),
                unselectedBackgroundColor: isDarkTheme == Brightness.light
                    ? Color(0xffF5F5F5)
                    : Color(0xff303030),
                labelStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  color: isDarkTheme == Brightness.light
                      ? Color(0xff303030)
                      : Color(0xffF5F5F5),
                  fontWeight: FontWeight.bold,
                ),
                radius: 20,
                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                tabs: [
                  Tab(text: 'Organizers'),
                  Tab(text: 'Team Members'),
                  Tab(text: 'Voluntarios'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          children: [OrganizersView(), MembersView(), VoluntariosView()],
        ),
      ),
    );
  }
}
