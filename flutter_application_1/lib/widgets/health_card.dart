import 'package:flutter/material.dart';

class HealthCard extends StatelessWidget {
  final String title;
  final String value;
  final String route;

  HealthCard({required this.title, required this.value, required this.route});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Card(
        margin: EdgeInsets.all(10),
        child: ListTile(
          title: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          subtitle: Text(value, style: TextStyle(fontSize: 16)),
          trailing: Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }
}
