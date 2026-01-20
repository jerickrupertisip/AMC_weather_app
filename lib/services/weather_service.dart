import "dart:convert";

import "package:http/http.dart" as http;
import "package:flutter/foundation.dart";
import "package:weather_app/models/weather.dart";

class WeatherService {
  static const String apiKey = "<API_KEY>";
  static const String baseUrl = "https://api.openweathermap.org/data/2.5/weather";

  static Future<Weather> getWeather(String cityName) async {
    try {
      String url = "$baseUrl?appid=$apiKey&q=$cityName&units=metric";

      if (kIsWeb) {
        url = "https://corsproxy.io/?" + Uri.encodeComponent(url);
      }
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception("City not found");
      } else {
        throw Exception("Failed to load weather");
      }
    } catch (e) {
      print("Error fetching weather: $e");
      throw Exception("Error fetching weather: $e");
    }
  }
}
