import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WantToBe extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final String buttonName;
  final String url;

  const WantToBe({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.buttonName,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = url.trim().isEmpty;

    return Container(
      height: 180,
      width: double.infinity,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            Color(0xff4385F6),
            Color(0xff0C9D58),
            Color(0xffEA4235),
            Color(0xffF9BB04),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12),
          GestureDetector(
            onTap: isDisabled
                ? null
                : () async {
                    final uri = Uri.parse(url);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri);
                    }
                  },
            child: Opacity(
              opacity: isDisabled ? 0.5 : 1.0,
              child: Container(
                height: 30,
                width: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 20,
                      color: isDisabled ? Colors.grey : Colors.black,
                    ),
                    SizedBox(width: 8),
                    Text(
                      buttonName,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: isDisabled ? Colors.grey : Colors.black,
                      ),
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
