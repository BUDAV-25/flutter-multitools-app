import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {

  TextEditingController nameController = TextEditingController();

  int? age;
  String stage = "";
  String imageUrl = "";

  Future<void> predictAge() async {

    String name = nameController.text;

    if (name.isEmpty) return;

    final response = await http.get(
      Uri.parse("https://api.agify.io/?name=$name"),
    );

    final data = jsonDecode(response.body);

    int predictedAge = data["age"] ?? 0;

    setState(() {

      age = predictedAge;

      if (predictedAge <= 17) {
        stage = "Joven";
        imageUrl = "https://cdn-icons-png.flaticon.com/512/2922/2922510.png";
      }
      else if (predictedAge <= 59) {
        stage = "Adulto";
        imageUrl = "https://cdn-icons-png.flaticon.com/512/2922/2922561.png";
      }
      else {
        stage = "Anciano";
        imageUrl = "https://cdn-icons-png.flaticon.com/512/2922/2922688.png";
      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Determinar Edad"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Text(
              "Ingrese un nombre",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Nombre",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: predictAge,
              child: const Text("Calcular Edad"),
            ),

            const SizedBox(height: 30),

            if (age != null) ...[
              
              Text(
                "Edad estimada: $age años",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                stage,
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 20),

              Image.network(
                imageUrl,
                height: 120,
              ),
            ]

          ],
        ),
      ),
    );
  }
}