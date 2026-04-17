import 'package:flutter/material.dart';

class WeatherScreen extends StatelessWidget {
  final Map<String, dynamic> city;

  const WeatherScreen({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(city['name'])),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              city['name'],
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "${city['temp']}°C",
              style: const TextStyle(fontSize: 50),
            ),

            const SizedBox(height: 10),

            Text(
              city['weather'],
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}