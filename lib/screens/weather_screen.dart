import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  double? temperature;
  double? windspeed;
  int? weathercode;
  String weatherText = "";
  IconData weatherIcon = Icons.cloud;

  @override
  void initState() {
    super.initState();
    getWeather();
  }

  Future<void> getWeather() async {

    final response = await http.get(
      Uri.parse(
        "https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true"
      ),
    );

    final data = jsonDecode(response.body);

    var weather = data["current_weather"];

    setState(() {

      temperature = weather["temperature"];
      windspeed = weather["windspeed"];
      weathercode = weather["weathercode"];

      // Interpretar clima
      if (weathercode == 0) {
        weatherText = "Soleado";
        weatherIcon = Icons.wb_sunny;
      }
      else if (weathercode! <= 3) {
        weatherText = "Parcialmente nublado";
        weatherIcon = Icons.cloud;
      }
      else if (weathercode! <= 60) {
        weatherText = "Lluvia";
        weatherIcon = Icons.grain;
      }
      else {
        weatherText = "Clima variable";
        weatherIcon = Icons.cloud_queue;
      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima en RD"),
      ),

      body: Center(
        child: temperature == null
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Icon(
                    weatherIcon,
                    size: 80,
                    color: Colors.orange,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    weatherText,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Temperatura: $temperature °C",
                    style: const TextStyle(fontSize: 20),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Viento: $windspeed km/h",
                    style: const TextStyle(fontSize: 18),
                  ),

                ],
              ),
      ),
    );
  }
}