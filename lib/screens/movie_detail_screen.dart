import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  MovieDetailScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(movie.imageUrl),
            SizedBox(height: 20),
            Text("Año: ${movie.year}", style: TextStyle(fontSize: 18)),
            Text("Director: ${movie.director}", style: TextStyle(fontSize: 18)),
            Text("Género: ${movie.genre}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Sinopsis:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(movie.synopsis, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
