class WeatherModel {
  final double latitude;
  final double longitude;
  final double temperature;
  final String temperatureUnit;

  WeatherModel({
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.temperatureUnit,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      temperature: (json['current_weather']['temperature'] as num).toDouble(),
      temperatureUnit: json['current_weather_units']['temperature'] ?? '°C',
    );
  }
}
