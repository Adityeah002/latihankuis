import 'package:flutter/material.dart';
import 'package:latihankuis/models/movie_list.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  Future<void> _launchUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $urlString';
    }
  }

  @override 
  Widget build(BuildContext context) {
    final movie = movieList[index];
    final String imageUrl = movie.imgUrl; 
    final String movieUrl = movie.movieUrl;

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Tahun: ${movie.year}", style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 16),
            Center(
              child: Container(
                height: 350,
                width: 250,
                margin: const EdgeInsets.only(bottom: 20.0),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const Text("Sinopsis:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(movie.synopsis),
            const SizedBox(height: 15),
            Text("Genre: ${movie.genre}"),
            Text("Sutradara: ${movie.director}"),
            Text("Pemeran Utama: ${movie.casts.join(', ')}"),
            Text("Rating: ${movie.rating}"),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _launchUrl(movieUrl);
                },
                icon: const Icon(Icons.public),
                label: const Text("Buka Link IMDb/Wikipedia"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 40),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ]
        ),
      ),
    );
  }
}