import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gdg_ica/core/widgets/custom_appbar_gdg.dart';
import 'package:go_router/go_router.dart';

class PersistentNavigation extends StatelessWidget {
  final StatefulNavigationShell shell;

  const PersistentNavigation({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarGdg(),
      body: shell,
      bottomNavigationBar: _CustomBottomNavigation(shell: shell),
    );
  }
}

class _CustomBottomNavigation extends StatelessWidget {
  const _CustomBottomNavigation({required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final bottomNavigationBarTheme = Theme.of(
      context,
    ).bottomNavigationBarTheme;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          onTap: shell.goBranch,
          currentIndex: shell.currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: bottomNavigationBarTheme.selectedItemColor,
          unselectedItemColor:bottomNavigationBarTheme.unselectedItemColor,

          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Equipo'),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.ticket, size: 20),
              label: 'Mis Tickets',
            ),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.photoFilm, size: 20),
              label: 'Memories',
            ),
          ],
        ),
      ),
    );
  }
}
