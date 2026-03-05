import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {

  TextEditingController pokemonController = TextEditingController();

  String image = "";
  int? baseExperience;
  List abilities = [];

  final AudioPlayer player = AudioPlayer();

  Future<void> getPokemon() async {

    String name = pokemonController.text.toLowerCase();

    if(name.isEmpty) return;

    final response = await http.get(
      Uri.parse("https://pokeapi.co/api/v2/pokemon/$name")
    );

    final data = jsonDecode(response.body);

    setState(() {

      image = data["sprites"]["front_default"];
      baseExperience = data["base_experience"];
      abilities = data["abilities"];

    });

  }

  Future<void> playSound(String name) async {

    String soundUrl =
        "https://play.pokemonshowdown.com/audio/cries/$name.mp3";

    await player.play(UrlSource(soundUrl));

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Buscar Pokémon"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: pokemonController,
              decoration: const InputDecoration(
                labelText: "Nombre del Pokémon",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: getPokemon,
              child: const Text("Buscar"),
            ),

            const SizedBox(height: 20),

            if(image.isNotEmpty) ...[

              Image.network(
                image,
                height: 150,
              ),

              const SizedBox(height: 10),

              Text(
                "Experiencia base: $baseExperience",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              const Text(
                "Habilidades:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
              ),

              ...abilities.map((a) =>
                Text(a["ability"]["name"])
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: (){
                  playSound(pokemonController.text.toLowerCase());
                },
                icon: const Icon(Icons.volume_up),
                label: const Text("Escuchar sonido"),
              )

            ]

          ],
        ),
      ),
    );
  }
}