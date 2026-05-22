import 'package:flutter/material.dart';
import 'package:wheather_app/models/wheather_model.dart';

class DetailsPage extends StatelessWidget {
  final Wheather wheather;

  const DetailsPage({super.key, required this.wheather});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          wheather.cityName,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),

      body: Center(
        child: Card(
          elevation: 50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundImage: NetworkImage(wheather.imageUrl),
                ),

                const SizedBox(height: 20),

                Text(
                  wheather.cityName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Temperature : ${wheather.temp}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Condition : ${wheather.condition}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 20),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    wheather.countryURL,
                    height: 80,
                    width: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error, size: 40),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
