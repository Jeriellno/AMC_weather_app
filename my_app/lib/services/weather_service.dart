import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = '8bfc3aa8badbff31c85282b75bc62ab5';
  static const String baseURL = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try { //step 1: complete API url
      final String url = '$baseURL?q=$cityName&appid=$apiKey&units=metric';
      //step 2 http get request
      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      //step 3: check https response status
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('city not found!');
      }
      else {
        throw Exception(
            'Failed to load Weather, status ${response.statusCode}');
      }
    }
    catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }
}