import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class UniversitiesScreen extends StatefulWidget {
  const UniversitiesScreen({super.key});

  @override
  State<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends State<UniversitiesScreen> {

  TextEditingController countryController = TextEditingController();

  List universities = [];

  Future<void> getUniversities() async {

    String country = countryController.text;

    if (country.isEmpty) return;

    final response = await http.get(
      Uri.parse("https://adamix.net/proxy.php?country=$country"),
    );

    final data = jsonDecode(response.body);

    setState(() {
      universities = data;
    });

  }

  Future<void> openWebsite(String url) async {

  if (!url.startsWith("http")) {
    url = "https://$url";
  }

  final Uri uri = Uri.parse(url);

  await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );

}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Universidades por País"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: countryController,
              decoration: const InputDecoration(
                labelText: "País (en inglés)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: getUniversities,
              child: const Text("Buscar Universidades"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: universities.length,
                itemBuilder: (context, index) {

                  var uni = universities[index];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),

                    child: ListTile(

                      title: Text(uni["name"] ?? ""),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text("Dominio: ${uni["domains"][0]}"),

                          const SizedBox(height: 5),

                          GestureDetector(
                            onTap: () {
                              openWebsite(uni["web_pages"][0]);
                            },
                            child: Text(
                              uni["web_pages"][0],
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          )

                        ],
                      ),
                    ),
                  );

                },
              ),
            )

          ],
        ),
      ),
    );
  }
}