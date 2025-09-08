import 'package:flutter/material.dart';


class Organizers extends StatelessWidget {
  const Organizers({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _Organizer(
          name: 'Eduardo Ormeño',
          profession: 'Ingeniero Sistemas',
          image: 'assets/images/eduardo.png',
        ),
        _Organizer(
          name: 'Alvaro Peña',
          profession: 'Programador Full Stack',
          image: 'assets/images/alvaro.png',
        ),
      ],
    );
  }
}

class _Organizer extends StatelessWidget {
  final String name;
  final String profession;
  final String image;

  const _Organizer({
    required this.name,
    required this.profession,
    required this.image, 
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Column(
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(image)),
            ),
          ),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(profession, style: TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}