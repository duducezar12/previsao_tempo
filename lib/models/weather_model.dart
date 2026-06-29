class WeatherReport {
  final double temperature;
  final double windSpeed;
  final int humidity;
  final double minTemp;
  final double maxTemp;
  final String condition;
  final String cityName;

  WeatherReport({
    required this.temperature,
    required this.windSpeed,
    required this.humidity,
    required this.minTemp,
    required this.maxTemp,
    required this.condition,
    required this.cityName,
  });

  factory WeatherReport.fromJson(Map<String, dynamic> json) {
    return WeatherReport(
      temperature:
          json['current']['temperature_2m'].toDouble(),

      windSpeed:
          json['current']['wind_speed_10m'].toDouble(),

      humidity:
          json['current']['relative_humidity_2m']
              .toInt(),

      minTemp:
          json['daily']['temperature_2m_min'][0]
              .toDouble(),

      maxTemp:
          json['daily']['temperature_2m_max'][0]
              .toDouble(),

      condition: 'Clima atualizado',

      cityName: 'Localizacao Atual',
    );
  }
}