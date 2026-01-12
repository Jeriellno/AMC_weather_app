class Weather {
  // Properties holding weather data.
  final String cityName;
  final double temperature;
  final String condition; // e.g., "Clouds", "Rain", "Clear"
  final String description; // e.g., "overcast clouds", "light rain"
  final int humidity;
  final double windSpeed;

  // Constructor to initialize all final fields.
  Weather({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  // Factory constructor to create a Weather object from a JSON map.
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      // Get 'name' from json; if null, use 'Unknown'.
      cityName: json['name'] ?? 'Unknown',
      // Extract temp and convert it to a double.
      temperature: (json['main']['temp'] ?? 0).toDouble(),
      // Extract the main weather condition.
      condition: json['weather'][0]['main'] ?? 'Unknown',
      // Extract the detailed weather description.
      description: json['weather'][0]['description'] ?? 'Unknown',
      // Extract humidity.
      humidity: json['main']['humidity'] ?? 0,
      // Extract wind speed and convert it to a double.
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
    );
  }
}
