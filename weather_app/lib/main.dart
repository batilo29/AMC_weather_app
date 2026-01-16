import 'package:flutter/material.dart';
import 'screens/weather_screen.dart'; // Import the weather screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Set WeatherScreen as the home widget
      home: const WeatherScreen(), 
      debugShowCheckedModeBanner: false, // Optional: hide the debug banner
    );
  }
}
