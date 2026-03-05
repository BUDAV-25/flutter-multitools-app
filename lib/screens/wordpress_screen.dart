import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WordpressScreen extends StatefulWidget {
  const WordpressScreen({super.key});

  @override
  State<WordpressScreen> createState() => _WordpressScreenState();
}

class _WordpressScreenState extends State<WordpressScreen> {

  List posts = [];

  @override
  void initState() {
    super.initState();
    getPosts();
  }

  Future<void> getPosts() async {

    final response = await http.get(
      Uri.parse("https://kinsta.com/wp-json/wp/v2/posts?per_page=3")
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        posts = data;
      });
    }
  }

  Future<void> openLink(String url) async {

    final Uri uri = Uri.parse(url);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

  }

  String removeHtmlTags(String htmlText) {
    return htmlText.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Noticias WordPress"),
      ),

      body: posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [

                  // LOGO WORDPRESS (URL MÁS ESTABLE)
                  Image.asset(
                    "assets/images/wordpress.png",
                    height: 80,
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: ListView.builder(
                      itemCount: posts.length,

                      itemBuilder: (context, index) {

                        var post = posts[index];

                        String title = post["title"]["rendered"];
                        String excerpt =
                            removeHtmlTags(post["excerpt"]["rendered"]);
                        String link = post["link"];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 15),

                          child: Padding(
                            padding: const EdgeInsets.all(15),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [

                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Text(excerpt),

                                const SizedBox(height: 10),

                                ElevatedButton(
                                  onPressed: (){
                                    openLink(link);
                                  },
                                  child: const Text("Visitar noticia"),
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