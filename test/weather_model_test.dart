import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a JSON response from OpenWeatherMap', () {
      // A realistic sample JSON response from the OpenWeatherMap API for Manila.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 300.53,
          "feels_like": 303.41,
          "temp_min": 300.43,
          "temp_max": 300.96,
          "pressure": 1014,
          "humidity": 77,
          "sea_level": 1014,
          "grnd_level": 1017
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.24,
          "deg": 13,
          "gust": 5.81
        },
        "clouds": {
          "all": 83
        },
        "dt": 1768266633,
        "sys": {
          "type": 2,
          "id": 2008256,
          "country": "PH",
          "sunrise": 1768256655,
          "sunset": 1768297466
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // Decode the JSON string into a Map.
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // Create a Weather object using the fromJson factory method.
      final Weather weather = Weather.fromJson(jsonMap);

      // Verify that the Weather object has the correct properties.
      expect(weather.city, 'Manila');
      expect(weather.temperature, 300.53);
      expect(weather.humidity, 77);
      expect(weather.windSpeed, 2.24);
    });
  });
}
