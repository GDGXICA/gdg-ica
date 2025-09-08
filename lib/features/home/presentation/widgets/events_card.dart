import 'package:flutter/material.dart';

class EventsCard extends StatelessWidget {
  const EventsCard({super.key});


  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: screenSize.width * 0.4 + 18,
          height: 138,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topLeft,
              radius: 1.0,
              colors: [Color.fromARGB(255, 97, 96, 96), Color(0xff101010)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Image.asset(
              'assets/images/devfestica.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: screenSize.width * 0.4 + 18,
          height: 138,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 1.0],
              colors: [Color(0xff1DE9B6), Color(0xff4FC2F8)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Image.asset('assets/images/womenday.png', fit: BoxFit.cover),
          ),
        ),
      ],
    );
  }
}