import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;

  MovieListPage({required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  List<Movie> movies = [
    Movie(
      title: "Descendants of the Sun",
      year: "2016",
      genre: "Drama / Romance",
      director: "Lee Eung-bok",
      cast: "Song Joong-ki, Song Hye-kyo",
      synopsis:
          "A love story between a soldier and a doctor who meet in a disaster zone.",
      rating: 8.5,
      image: "assets/images/dots.jpg",
      wiki: "https://en.wikipedia.org/wiki/Descendants_of_the_Sun",
    ),
    Movie(
      title: "The Manipulated",
      year: "2024",
      genre: "Thriller",
      director: "Kim Jin-won",
      cast: "Ji Chang-wook",
      synopsis: "A man falsely accused of a crime seeks revenge.",
      rating: 8.0,
      image: "assets/images/manipulated.jpg",
      wiki: "https://en.wikipedia.org/wiki/The_Manipulated",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${widget.username}"),
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                movie.image,
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text("${movie.title} (${movie.year})"),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.genre),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange),
                      Text("${movie.rating}/10")
                    ],
                  )
                ],
              ),
              trailing: IconButton(
                icon: Icon(
                  Icons.bookmark,
                  color: movie.isAdded ? Colors.blue : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    movie.isAdded = !movie.isAdded;
                  });
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MovieDetailPage(movie: movie),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
