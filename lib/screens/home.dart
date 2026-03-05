import 'package:flutter/material.dart';
import 'gender_screen.dart';
import 'age_screen.dart';
import 'universities_screen.dart';
import 'weather_screen.dart';
import 'pokemon_screen.dart';
import 'wordpress_screen.dart';
import 'about_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MultiTools App"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,

          children: [

            // 👦 PREDECIR GENERO
            _menuCard(
              context,
              "Predecir Género",
              Icons.person,
              Colors.blue,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GenderScreen(),
                  ),
                );
              },
            ),

            // 👶 PREDECIR EDAD
            _menuCard(
              context,
              "Predecir Edad",
              Icons.cake,
              Colors.orange,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AgeScreen(),
                  ),
                );
              },
            ),

            // 🎓 UNIVERSIDADES
            _menuCard(
              context,
              "Universidades",
              Icons.school,
              Colors.green,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UniversitiesScreen(),
                  ),
                );
              },
            ),

            // 🌤 CLIMA RD
            _menuCard(
              context,
              "Clima RD",
              Icons.cloud,
              Colors.lightBlue,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WeatherScreen(),
                  ),
                );
              },
            ),

            // ⚡ POKEMON
            _menuCard(
              context,
              "Pokemon",
              Icons.catching_pokemon,
              Colors.red,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PokemonScreen(),
                  ),
                );
              },
            ),

            // 📰 WORDPRESS
            _menuCard(
              context,
              "Noticias WP",
              Icons.article,
              Colors.purple,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WordpressScreen(),
                  ),
               );
              },
            ),

            // 👨‍💻 ACERCA DE
            _menuCard(
              context,
              "Acerca de",
              Icons.info,
              Colors.grey,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutScreen(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }

  Widget _menuCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      VoidCallback onTap) {

    return InkWell(
      onTap: onTap,

      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              size: 50,
              color: color,
            ),

            const SizedBox(height: 15),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}