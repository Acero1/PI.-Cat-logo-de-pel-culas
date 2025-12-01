import 'package:flutter/material.dart';
import '../services/movie_service.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';
import 'admin_screen.dart';

class CatalogScreen extends StatelessWidget {
  final MovieService movieService = MovieService();

  @override
  Widget build(BuildContext context) {
    final movies = movieService.getMovies();

    return Scaffold(
      appBar: AppBar(
        title: Text("Catálogo"),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AdminScreen()));
              },
              icon: Icon(Icons.admin_panel_settings))
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: movies.length,
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          MovieDetailScreen(movie: movies[i])));
            },
            child: MovieCard(movie: movies[i]),
          );
        },
      ),
    );
  }
}
