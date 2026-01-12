import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Make sure this path correctly points to your Weather model file.
import 'package:my_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a JSON object to a Weather model', () {
      // A realistic JSON response sample for Manila from the OpenWeatherMap API.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 804,
            "main": "Clouds",
            "description": "overcast clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 26.2,
          "feels_like": 28.8,
          "temp_min": 24.8,
          "temp_max": 28,
          "pressure": 1013,
          "humidity": 79
        },
        "visibility": 10000,
        "wind": {
          "speed": 4.1,
          "deg": 110
        },
        "clouds": {
          "all": 100
        },
        "dt": 1673458800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673475780,
          "sunset": 1673516647
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 1. Decode the JSON string into a Map.
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Use the fromJson factory to create a Weather object.
      final Weather weather = Weather.fromJson(jsonMap);

      // 3. Verify that the created object has the correct properties.
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 26.2);
      expect(weather.condition, 'Clouds');
      // It's good practice to test all properties you are parsing.
      expect(weather.description, 'overcast clouds');
      expect(weather.humidity, 79);
      expect(weather.windSpeed, 4.1);
    });
  });
}
