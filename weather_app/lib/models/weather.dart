// D:/AMC_Aquino/weather_app/lib/models/weather.dart

class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  /// Factory constructor to create a Weather instance from a JSON map.
  ///
  /// This constructor safely parses the nested structure of the OpenWeatherMap API response
  /// and provides default values for missing or null data to prevent runtime errors.
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      // Access 'name' from the top level, default to 'Unknown' if not present
      city: json['name'] ?? 'Unknown',

      // Access 'temp' from the nested 'main' object.
      // Defaults to 0.0 if 'main' or 'temp' is null.
      temperature: (json['main']?['temp'] as num?)?.toDouble() ?? 0.0,

      // Access 'main' from the first item in the 'weather' list.
      // This is the most complex parsing logic and the most likely source of the error.
      description: (json['weather'] as List?)?.isNotEmpty == true
      // This safely casts the first list item to a Map before accessing its 'main' key.
          ? ((json['weather'][0] as Map<String, dynamic>?)?['main'] ?? 'No data')
          : 'No data', // <<< THE EXTRA COMMA HAS BEEN REMOVED FROM HERE

      // Access 'humidity' from the nested 'main' object.
      // Defaults to 0 if 'main' or 'humidity' is null.
      humidity: (json['main']?['humidity'] as num?)?.toInt() ?? 0,

      // Access 'speed' from the nested 'wind' object.
      // Defaults to 0.0 if 'wind' or 'speed' is null.
      windSpeed: (json['wind']?['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
