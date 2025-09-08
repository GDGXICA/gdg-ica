import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:gdg_ica/features/team/presentation/widgets/team_widgets.dart';
import 'package:gdg_ica/core/constants/app_images.dart';

class MembersView extends StatefulWidget {
  const MembersView({super.key});

  @override
  State<MembersView> createState() => _MembersViewState();
}

class _MembersViewState extends State<MembersView> {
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
                          name: 'David Mario Licla',
                          image: 'assets/images/team_member.png',
                          profesion: 'Software Engineer | Front End Engineer',
                          ocupacion:
                              'Miembro del Área de Desarrollo Web y Móvil',
                          memberSince: 'Miembro desde el 2024',
                          responsabilities: [
                            'Desarrollo Front-end de la página web.',
                            'Apoyar en los eventos de la comunidad.',
                          ],
                          tecnologies: ['CSS', 'Frontend'],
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
                Text('$_totalPages Team Members'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
