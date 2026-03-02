import 'package:flutter/material.dart';
import '../main.dart';
import './pantalla2.dart';
import './pantalla3.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NETFLIX',
            style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 28,
                letterSpacing: -1)),
        backgroundColor: Colors.black,
        elevation: 0,
        actions: const [
          Icon(Icons.cast),
          SizedBox(width: 15),
          Icon(Icons.search),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/0/0b/Netflix-avatar.png',
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.account_box,
                              size: 50, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Hola Edgar Leal 6 I",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    Text("¿Qué vamos a ver hoy?",
                        style: TextStyle(color: Colors.grey[400])),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(8)),
              child: const TextField(
                decoration: InputDecoration(
                    hintText: "Buscar películas...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey)),
              ),
            ),
            const SizedBox(height: 30),
            _sectionHeader("Tendencias Ahora"),
            const SizedBox(height: 15),
            Row(
              children: [
                _movieCard(context, movies[0], false),
                const SizedBox(width: 15),
                _movieCard(context, movies[1], false),
              ],
            ),
            const SizedBox(height: 30),
            _sectionHeader("Canales de Estreno"),
            const SizedBox(height: 15),
            Row(
              children: [
                _movieCard(context, movies[2], true),
                const SizedBox(width: 15),
                _movieCard(context, movies[3], true),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String text) => Text(text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));

  Widget _movieCard(BuildContext context, Movie movie, bool isReproductor) {
    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => isReproductor
                  ? PantallaReproductor(movie: movie)
                  : PantallaDetalle(movie: movie),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: isReproductor
                  ? const Color(0xFFB71C1C)
                  : Colors.grey[900],
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  movie.imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    color: Colors.black,
                    child:
                        const Center(child: Icon(Icons.error, color: Colors.red)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(movie.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text(movie.director,
                  style: const TextStyle(fontSize: 10, color: Colors.white60)),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.hd_outlined, size: 14, color: Colors.red),
                const SizedBox(width: 5),
                Text(movie.duration, style: const TextStyle(fontSize: 9))
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
