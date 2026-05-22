import 'package:flutter/material.dart';
import 'package:wheather_app/models/wheather_model.dart';
import 'package:wheather_app/screens/DetailsPage.dart';

class Listtilewidget extends StatelessWidget {
  final Wheather wheather;

  const Listtilewidget({super.key, required this.wheather});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        child: ListTile(
          contentPadding: const EdgeInsets.all(12),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsPage(wheather: wheather),
              ),
            );
          },

          leading: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(wheather.countryURL),
          ),

          title: Text(
            wheather.cityName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              "${wheather.temp} °C",
              style: const TextStyle(fontSize: 15),
            ),
          ),

          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: Colors.deepOrangeAccent,
          ),
        ),
      ),
    );
  }
}
