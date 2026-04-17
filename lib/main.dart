import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),

        '/weather': (context) {
          final city =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

          return WeatherScreen(city: city);
        },
      },
    );
  }
}