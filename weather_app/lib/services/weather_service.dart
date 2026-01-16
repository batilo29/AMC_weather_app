import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {

  // TODO: Replace with your own API key from https://openweathermap.org/api
  static const String apiKey = 'a8b643763f32f1a1e54c10ad8ac3f888';
  static const String baseUrl = 'https://api.openweather.org/data/2.5/weather';


  static Future<Weather> getWeather(String cityName) async {


    try {
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      final http.Response response = await http.get (
        Uri.parse(url),
        headers:{'Content-Type': 'application/json'},

      );

      if(response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);  
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 401) {
        // 401 Unauthorized: Invalid API Key
        throw Exception('Invalid API key. Please check your weather_service.dart file.');
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling.');
      }
      else {
        // Handle other potential errors (e.g., 500 Internal Server Error)
        throw Exception('Failed to fetch weather data (Error ${response.statusCode})');
      }
    }
    catch(e) {
      // Handle network errors or other exceptions
      throw Exception('Failed to connect to the weather service. Please check your internet connection.');
    }
  }
}