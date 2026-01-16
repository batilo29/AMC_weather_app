// D:/AMC_Aquino/weather_app/test/weather_model_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Make sure this import path correctly points to your Weather model
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a typical JSON response from OpenWeatherMap', () {
      // A realistic sample JSON response for Manila from the OpenWeatherMap API.
      const jsonString = '''
      {
        "coord": {"lon": 120.98, "lat": 14.6},
        "weather": [{"id": 803, "main": "Clouds", "description": "broken clouds", "icon": "04n"}],
        "base": "stations",
        "main": {"temp": 299.15, "feels_like": 303.15, "temp_min": 299.15, "temp_max": 299.15, "pressure": 1011, "humidity": 78},
        "visibility": 10000,
        "wind": {"speed": 2.57, "deg": 200},
        "clouds": {"all": 75},
        "dt": 1609459200,
        "sys": {"type": 1, "id": 8160, "country": "PH", "sunrise": 1609453309, "sunset": 1609494249},
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Arrange
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Act
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert
      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila');
      expect(weather.temperature, closeTo(299.15, 0.01));
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 78);
      expect(weather.windSpeed, closeTo(2.57, 0.01));
    });

    test('should handle missing or null data gracefully', () {
      const jsonString = '{"name": "Manila"}';
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final weather = Weather.fromJson(jsonMap);

      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila');
      expect(weather.temperature, 0.0);
      expect(weather.description, 'No data');
      expect(weather.humidity, 0);
      expect(weather.windSpeed, 0.0);
    });

    test('should handle completely empty JSON', () {
      const jsonString = '{}';
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final weather = Weather.fromJson(jsonMap);

      expect(weather, isA<Weather>());
      expect(weather.city, 'Unknown');
      expect(weather.temperature, 0.0);
      expect(weather.description, 'No data');
      expect(weather.humidity, 0);
      expect(weather.windSpeed, 0.0);
    });
  });
}
