import 'package:flutter/material.dart';
import 'mis pantallas/Inicio.dart';

// Modelo de datos para las películas
class Movie {
  final String title;
  final String director;
  final String duration;
  final String imageUrl;
  final String sinopsis;
  final List<String> scenes;

  const Movie({
    required this.title,
    required this.director,
    required this.duration,
    required this.imageUrl,
    this.sinopsis = "",
    this.scenes = const [],
  });
}

// Lista de películas con URLs de imágenes actualizadas
final List<Movie> movies = [
  const Movie(
      title: "AVENGERS: ENDGAME",
      director: "Dir: Anthony Russo",
      duration: "3h 1min",
      imageUrl:
          'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg',
      scenes: [
        "Escena 01: El Chasquido",
        "Escena 02: El Plan",
        "Escena 03: Batalla Final"
      ],
      sinopsis:
          "Los Vengadores restantes deben encontrar una manera de traer de vuelta a sus aliados para un enfrentamiento épico con Thanos."),
  const Movie(
      title: "INTERSTELLAR",
      director: "Dir: C. Nolan",
      duration: "2h 49min",
      imageUrl:
          'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      scenes: [
        "Escena 01: La Tierra Moribunda",
        "Escena 02: El Agujero de Gusano",
        "Escena 03: El Planeta de Miller"
      ],
      sinopsis:
          "Un equipo de exploradores viaja a través de un agujero de gusano en el espacio en un intento de asegurar la supervivencia de la humanidad."),
  const Movie(
      title: "THE BATMAN",
      director: "Dir: Matt Reeves",
      duration: "176 Min",
      imageUrl:
          'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      sinopsis:
          "Batman explora la corrupción en Gotham mientras persigue al Acertijo, un asesino que apunta a la élite política."),
  const Movie(
      title: "JOKER",
      director: "Dir: Todd Phillips",
      duration: "122 Min",
      imageUrl:
          'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
      sinopsis:
          "En Gotham, Arthur Fleck, un comediante con problemas mentales, es maltratado por la sociedad. Esto lo lleva a un espiral de locura y crimen."),
];

// --------------------------------------------------------------------------
// MAIN
// --------------------------------------------------------------------------
void main() {
  runApp(MaterialApp(
    title: 'Netflix Movies',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.black,
      primaryColor: Colors.red,
    ),
    home: const Inicio(),
  ));
}
