import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:previsao_tempo/repository/database_helper.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController cidadeController =
      TextEditingController();

  List<String> estados = [
    'AC',
    'AL',
    'AP',
    'AM',
    'BA',
    'CE',
    'DF',
    'ES',
    'GO',
    'MA',
    'MT',
    'MS',
    'MG',
    'PA',
    'PB',
    'PR',
    'PE',
    'PI',
    'RJ',
    'RN',
    'RS',
    'RO',
    'RR',
    'SC',
    'SP',
    'SE',
    'TO',
  ];

  String estadoSelecionado = 'PR';

  String cidade = '';
  String temperatura = '';
  String vento = '';
  String minima = '';
  String maxima = '';
  String humidade = '';

  bool carregando = true;

  @override
  void initState() {
    super.initState();
    carregarClimaAtual();
  }

  Future<void> carregarClimaAtual() async {
    final data = await DatabaseHelper.instance.getLocation();

    if (data != null) {
      double latitude = data['latitude'];
      double longitude = data['longitude'];

      buscarClima(
        latitude,
        longitude,
        'Sua localização',
      );
    }
  }

  Future<void> buscarClima(
    double latitude,
    double longitude,
    String nomeCidade,
  ) async {
    setState(() {
      carregando = true;
    });

    final url =
        'https://api.open-meteo.com/v1/forecast?latitude=$latitude&longitude=$longitude&current=temperature_2m,relative_humidity_2m,wind_speed_10m&daily=temperature_2m_max,temperature_2m_min&timezone=auto';

    final response = await http.get(
      Uri.parse(url),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      setState(() {
        cidade = nomeCidade;

        temperatura =
            '${json['current']['temperature_2m']} °C';

        vento =
            '${json['current']['wind_speed_10m']} km/h';

        humidade =
            '${json['current']['relative_humidity_2m']} %';

        minima =
            '${json['daily']['temperature_2m_min'][0]} °C';

        maxima =
            '${json['daily']['temperature_2m_max'][0]} °C';

        carregando = false;
      });
    } else {
      setState(() {
        carregando = false;
      });
    }
  }

  Future<void> pesquisarCidade() async {
    String cidadeDigitada =
        cidadeController.text.trim();

    if (cidadeDigitada.isEmpty) {
      return;
    }

    setState(() {
      carregando = true;
    });

    final geoUrl =
        'https://geocoding-api.open-meteo.com/v1/search?name=$cidadeDigitada&count=10&language=pt&format=json';

    final response = await http.get(
      Uri.parse(geoUrl),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      if (json['results'] != null) {
        List resultados = json['results'];

        for (var cidadeEncontrada in resultados) {
          double latitude =
              cidadeEncontrada['latitude'];

          double longitude =
              cidadeEncontrada['longitude'];

          String nomeCidade =
              cidadeEncontrada['name'];

          buscarClima(
            latitude,
            longitude,
            '$nomeCidade - $estadoSelecionado',
          );

          return;
        }
      }

      setState(() {
        carregando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cidade não encontrada',
          ),
        ),
      );
    } else {
      setState(() {
        carregando = false;
      });
    }
  }

  Widget cardInfo(
    String titulo,
    String valor,
    IconData icone,
  ) {
    return Container(
      width: 160,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            icone,
            color: Colors.white,
            size: 40,
          ),
          SizedBox(height: 10),
          Text(
            titulo,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 8),
          Text(
            valor,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Previsão do Tempo',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: carregando
          ? Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: cidadeController,
                    style: TextStyle(
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      hintText:
                          'Digite a cidade',
                      hintStyle: TextStyle(
                        color: Colors.white70,
                      ),
                      filled: true,
                      fillColor:
                          Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.2),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: DropdownButton<String>(
                      value: estadoSelecionado,
                      dropdownColor: Colors.blue,
                      isExpanded: true,
                      underline: SizedBox(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                      items: estados.map((estado) {
                        return DropdownMenuItem(
                          value: estado,
                          child: Text(estado),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          estadoSelecionado =
                              value!;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: pesquisarCidade,
                    child: Text(
                      'Pesquisar Cidade',
                    ),
                  ),
                  SizedBox(height: 30),
                  Icon(
                    Icons.cloud,
                    size: 120,
                    color: Colors.white,
                  ),
                  SizedBox(height: 20),
                  Text(
                    cidade,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    temperatura,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),
                  Wrap(
                    alignment:
                        WrapAlignment.center,
                    children: [
                      cardInfo(
                        'Vento',
                        vento,
                        Icons.air,
                      ),
                      cardInfo(
                        'Humidade',
                        humidade,
                        Icons.water_drop,
                      ),
                      cardInfo(
                        'Mínima',
                        minima,
                        Icons.thermostat,
                      ),
                      cardInfo(
                        'Máxima',
                        maxima,
                        Icons.sunny,
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}