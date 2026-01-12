class Weather{
// Properties (fields) that hold our weather data
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

// Constructor: Initialize all fields
  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

// Factory constructor to parse JSON safely
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'] ?? 'Unknown',
      temperature: (json['main']?['temp'] is num)
          ? (json['main']?['temp'] as num).toDouble()
          : 0.0,
      description: (json['weather'] != null && json['weather'].isNotEmpty)
          ? json['weather'][0]['main'] ?? 'Unknown'
          : 'Unknown',
      humidity: (json['main']?['humidity'] is int)
          ? json['main']?['humidity'] as int
          : 0,
      windSpeed: (json['wind']?['speed'] is num)
          ? (json['wind']?['speed'] as num).toDouble()
          : 0.0,
    );
  }
}
