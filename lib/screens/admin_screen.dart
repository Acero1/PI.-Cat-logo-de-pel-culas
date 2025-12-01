import 'package:flutter/material.dart';
import '../services/movie_service.dart';
import '../models/movie.dart';

class AdminScreen extends StatefulWidget {
  @override
  _AdminScreenState createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final MovieService movieService = MovieService();

  final titleCtrl = TextEditingController();
  final yearCtrl = TextEditingController();
  final directorCtrl = TextEditingController();
  final genreCtrl = TextEditingController();
  final synopsisCtrl = TextEditingController();
  final imageCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Administración")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text("Agregar película", style: TextStyle(fontSize: 20)),
            TextField(controller: titleCtrl, decoration: InputDecoration(labelText: "Título")),
            TextField(controller: yearCtrl, decoration: InputDecoration(labelText: "Año")),
            TextField(controller: directorCtrl, decoration: InputDecoration(labelText: "Director")),
            TextField(controller: genreCtrl, decoration: InputDecoration(labelText: "Género")),
            TextField(controller: synopsisCtrl, decoration: InputDecoration(labelText: "Sinopsis")),
            TextField(controller: imageCtrl, decoration: InputDecoration(labelText: "URL de imagen")),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {
                  movieService.addMovie(
                    Movie(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleCtrl.text,
                      year: int.parse(yearCtrl.text),
                      director: directorCtrl.text,
                      genre: genreCtrl.text,
                      synopsis: synopsisCtrl.text,
                      imageUrl: imageCtrl.text,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Película agregada")));
                },
                child: Text("Agregar")),
          ],
        ),
      ),
    );
  }
}
