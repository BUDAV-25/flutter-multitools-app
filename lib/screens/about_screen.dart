import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> openLink(String url) async {
    Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const CircleAvatar(
                radius: 70,
                backgroundImage:
                    AssetImage("assets/images/Foto.jpg"),
              ),

              const SizedBox(height: 20),

              const Text(
                "Benny Ulises Ddel Amparo Villanueva",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Tecnólogo en Desarrollo de Software",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),

              const Text(
                "Aplicación MultiTools creada como proyecto académico. "
                "Incluye varias herramientas como predicción de género, edad, "
                "universidades por país, clima, Pokémon y noticias.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              ListTile(
                leading: const Icon(Icons.email),
                title: const Text("bennydelamparo@email.com"),
              ),

              ListTile(
                leading: const Icon(Icons.phone),
                title: const Text("+1 849-524-2245"),
              ),

              ListTile(
                leading: const Icon(Icons.link),
                title: const Text("GitHub / Portafolio"),
                onTap: () {
                  openLink("https://github.com/BUDAV-25");
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}