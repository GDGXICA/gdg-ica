import 'dart:async';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PatrocinadorCard extends StatefulWidget {
  const PatrocinadorCard({super.key});

  @override
  State<PatrocinadorCard> createState() => _PatrocinadorCardState();
}

class _PatrocinadorCardState extends State<PatrocinadorCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoSlideTimer;
  final int _totalPages = 5;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % _totalPages;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );

        setState(() {
          _currentPage = nextPage;
        });
      }
    });
  }

  void _stopAutoSlide() {
    _autoSlideTimer?.cancel();
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return SizedBox(
      height: 160,
      width: screenSize.width * 0.9 + 30,
      child: Column(
        children: [
          // Card Patrocinador
          SizedBox(
            height: 120,
            child: NotificationListener(
              onNotification: (notification) {
                if (notification is ScrollStartNotification) {
                  _stopAutoSlide();
                } else if (notification is ScrollEndNotification) {
                  _startAutoSlide();
                }
                return false;
              },
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return _Card(screenSize: screenSize);
                },
                itemCount: 5,
              ),
            ),
          ),

          
          SizedBox(height: 10),

          // DOTS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: List.generate(5, (index) {
              bool isActive = _currentPage == index;

              return TweenAnimationBuilder<double>(
                key: ValueKey(index), // asegura que se reinicie al cambiar
                tween: Tween<double>(
                  begin: isActive ? 0.0 : 1.0,
                  end: isActive ? 1.0 : 0.0,
                ),
                duration: Duration(
                  seconds: isActive ? 4 : 0,
                ), // sincroniza con el slide
                builder: (context, value, child) {
                  return Container(
                    height: 10,
                    width: 10 + (30 * value), // ancho crece hasta 40
                    decoration: BoxDecoration(
                      color: isActive
                          ? Color(0xff005EFF).withAlpha(150)
                          : Color(0xffD5D5D5).withAlpha(155),
                      borderRadius: BorderRadius.circular(50),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.screenSize});

  final Size screenSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [Color(0xff0E3EB8), Color(0xff061C52)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 15,
            top: 20,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FaIcon(FontAwesomeIcons.google, color: Colors.white),
                SizedBox(height: 5),
                Text(
                  'Google',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Technology company',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          Positioned(
            right: 10,
            top: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                color: Color(0xffFFFFFF).withAlpha(235),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Platinium',
                style: TextStyle(
                  color: Color(0xff0E3EB8),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
