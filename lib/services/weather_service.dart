import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:previsao_tempo/models/weather_model.dart';

class WeatherService {
  static Future<WeatherReport> fetchWeather({
    required double latitude,
    required double longitude,
  }) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$latitude'
      '&longitude=$longitude'
      '&current=temperature_2m,wind_speed_10m,relative_humidity_2m'
      '&daily=temperature_2m_max,temperature_2m_min'
      '&timezone=auto',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return WeatherReport.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception('Erro ao buscar clima');
  }
}