import 'package:flutter/material.dart';
import 'package:myapp/main.dart';

class PantallaDetalle extends StatelessWidget {
  final Movie movie;
  const PantallaDetalle({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        backgroundColor: Colors.red[900],
        actions: const [
          Icon(Icons.share),
          SizedBox(width: 10),
          Icon(Icons.download),
          SizedBox(width: 15)
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 30),
            width: double.infinity,
            color: Colors.black,
            child: Column(
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      movie.imageUrl,
                      height: 150,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.movie_creation_outlined,
                              size: 80, color: Colors.red),
                    )),
                const SizedBox(height: 15),
                Text(movie.title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                Text(movie.director,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: movie.scenes.length,
              itemBuilder: (context, index) {
                return _episodeItem(movie.scenes[index]);
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _episodeItem(String title) {
    return Card(
      color: Colors.grey[900],
      child: ListTile(
        leading: const Icon(Icons.play_arrow, color: Colors.red),
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing:
            const Icon(Icons.download_done, size: 18, color: Colors.green),
      ),
    );
  }
}
