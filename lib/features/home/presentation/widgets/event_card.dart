import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final String image;
  final List<Color> gradientButton;
  final bool? isPresencial;
  const EventCard({
    super.key,
    required this.image,
    required this.gradientButton,
    this.isPresencial = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return Container(
      margin: EdgeInsets.only(bottom: 10),
      height: 155,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkTheme == Brightness.dark
            ? Color(0xff323232)
            : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(2, 2),
            blurRadius: 12,
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 5, top: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Power BI',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffD4E1FD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isPresencial! ? 'Presencial' : 'Virtual',
                          style: TextStyle(
                            color: Color(0xff021C51),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Información del evento
                SizedBox(
                  child: Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.date_range_outlined, color: Colors.blue),
                      Text(
                        'Sábado, 16 de Agosto del 2025',
                        style: TextStyle(fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.access_time, color: Colors.red),
                      Text(
                        '9:00 am - 1:00 pm',
                        style: TextStyle(fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.place, color: Colors.green),
                      Text(
                        'Zegel - Sede Ica - Av. Cutervo',
                        style: TextStyle(fontSize: 12),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                GestureDetector(
                  child: Container(
                    height: 22,
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      gradient: LinearGradient(colors: gradientButton),
                    ),
                    child: Center(
                      child: Text(
                        '¡Inscríbete ya!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}
