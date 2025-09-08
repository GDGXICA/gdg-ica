import 'package:flutter/material.dart';

class CustomAccordion extends StatefulWidget {
  final String title;
  final List<String> details;
  final List<Color> color;
  final IconData icon;
  const CustomAccordion({
    super.key,
    required this.title,
    required this.details,
    required this.color,
    required this.icon,
  });

  @override
  State<CustomAccordion> createState() => _CustomAccordionState();
}

class _CustomAccordionState extends State<CustomAccordion> {
  _CustomAccordionState();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(colors: widget.color),
            ),
            child: Center(child: Icon(widget.icon, color: Colors.white)),
          ),
          title: Text(
            widget.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          children: List.generate(widget.details.length, (index) {
            return _AccordionDetails(
              color: widget.color[0],
              description: widget.details[index],
            );
          }),
        ),
      ),
    );
  }
}

class _AccordionDetails extends StatelessWidget {
  final String description;
  final Color color;

  const _AccordionDetails({required this.description, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: color),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              description,
              softWrap: true,
              style: TextStyle(fontSize: 13),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
