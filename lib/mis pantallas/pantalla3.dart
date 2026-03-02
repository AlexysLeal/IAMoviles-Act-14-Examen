import 'package:flutter/material.dart';
import 'package:myapp/main.dart';

class PantallaReproductor extends StatelessWidget {
  final Movie movie;
  const PantallaReproductor({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        backgroundColor: Colors.black,
        actions: const [
          Icon(Icons.high_quality),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 15)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(movie.imageUrl),
                  fit: BoxFit.cover,
                ),
                border: Border.all(color: Colors.red.withOpacity(0.5)),
              ),
              child: const Center(
                  child: Icon(Icons.play_arrow, size: 80, color: Colors.white70)),
            ),
            const SizedBox(height: 20),
            Text(movie.title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const LinearProgressIndicator(
                value: 0.4, color: Colors.red, backgroundColor: Colors.white10),
            const SizedBox(height: 25),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.skip_previous, size: 40),
                Icon(Icons.pause_circle_filled, size: 70, color: Colors.white),
                Icon(Icons.skip_next, size: 40),
              ],
            ),
            const SizedBox(height: 30),
            const Divider(color: Colors.grey),
            Text(
              movie.sinopsis,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
