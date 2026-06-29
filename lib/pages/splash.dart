import 'package:flutter/material.dart';
import 'package:previsao_tempo/pages/home.dart';
import 'package:previsao_tempo/repository/database_helper.dart';
import 'package:previsao_tempo/services/location_service.dart';

class SplashPage extends StatefulWidget {
  SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    loadApp();
  }

  Future<void> loadApp() async {
    final position = await LocationService.getCurrentLocation();

    if (position != null) {
      await DatabaseHelper.instance.saveLocation(
        position.latitude,
        position.longitude,
      );
    }

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud,
              color: Colors.white,
              size: 100,
            ),
            SizedBox(height: 20),
            Text(
              'Previsão do Tempo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}