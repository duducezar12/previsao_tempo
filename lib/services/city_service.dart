import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:previsao_tempo/models/city_model.dart';

class CityService {
  static const _baseUrl =
      'https://servicodados.ibge.gov.br/api/v1/localidades';

  static Future<List<CityModel>> fetchCityByState(String uf) async {
    final url = Uri.parse('$_baseUrl/estados/$uf/municipios');
    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar cidades: ${response.statusCode}');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    final cities = decoded
        .map((item) => CityModel.fromJson(item as Map<String, dynamic>))
        .toList();

    cities.sort((a, b) => (a.nome ?? '').compareTo(b.nome ?? ''));
    return cities;
  }
}
