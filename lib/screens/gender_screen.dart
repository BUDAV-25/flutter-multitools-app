import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {

  TextEditingController nameController = TextEditingController();

  String gender = "";
  Color backgroundColor = Colors.white;

  Future<void> predictGender() async {

    String name = nameController.text;

    if(name.isEmpty) return;

    final response = await http.get(
      Uri.parse("https://api.genderize.io/?name=$name")
    );

    final data = jsonDecode(response.body);

    setState(() {

      gender = data["gender"] ?? "Desconocido";

      if(gender == "male"){
        backgroundColor = Colors.blue[200]!;
      }
      else if(gender == "female"){
        backgroundColor = Colors.pink[200]!;
      }
      else{
        backgroundColor = Colors.grey[300]!;
      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Predecir Género"),
      ),

      body: Container(
        color: backgroundColor,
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
              onPressed: predictGender,
              child: const Text("Predecir"),
            ),

            const SizedBox(height: 30),

            Text(
              "Género: $gender",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }
}