import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gdg_ica/features/team/presentation/widgets/team_widgets.dart';
import 'package:gdg_ica/core/constants/app_images.dart';

class OrganizersView extends StatefulWidget {
  const OrganizersView({super.key});

  @override
  State<OrganizersView> createState() => _OrganizersViewState();
}

class _OrganizersViewState extends State<OrganizersView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 5;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Stack(
              children: [
                Center(
                  child: SizedBox(
                    height: 565,
                    width: 260,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _totalPages,
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                      },
                      itemBuilder: (context, index) {
                        return CardOrganizer(
                          name: 'Eduardo Ormeño Meneses',
                          image: 'assets/images/organizer.png',
                          profesion:
                              'Desarrollador de Software | Data Engineer | GitHub Campus Expert',
                          ocupacion: 'Lead Organizer del GDG Ica',
                          memberSince: 'Miembro desde el 2019',
                          responsabilities: [
                            'Dirección estratégica de la comunidad.',
                            'Coordinación con Google.',
                          ],
                          tecnologies: ['GitHub', 'Full Stack'],
                          urlInstagram: 'https://instagram.com',
                          urlLinkedin: 'https://linkedin.com',
                        );
                      },
                    ),
                  ),
                ),
                // Botón Izquierda
                Positioned(
                  top: 250,
                  left: 0,
                  child: GestureDetector(
                    onTap: _currentPage > 0 ? _previousPage : null,
                    child: Opacity(
                      opacity: _currentPage > 0 ? 1.0 : 0.3,
                      child: NavigationArrowButton(isLeft: true),
                    ),
                  ),
                ),
                // Botón Derecha
                Positioned(
                  top: 250,
                  right: 0,
                  child: GestureDetector(
                    onTap: _currentPage < _totalPages - 1 ? _nextPage : null,
                    child: Opacity(
                      opacity: _currentPage < _totalPages - 1 ? 1.0 : 0.3,
                      child: NavigationArrowButton(isLeft: false),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 10),
            child: Row(
              children: [
                SvgPicture.asset(AppImages.organizers, height: 20),
                const SizedBox(width: 5),
                Text('$_totalPages Organizers'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
