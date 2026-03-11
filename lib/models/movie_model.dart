class Movie {
  String title;
  String year;
  String genre;
  String director;
  String cast;
  String synopsis;
  double rating;
  String image;
  String wiki;

  bool isAdded;

  Movie({
    required this.title,
    required this.year,
    required this.genre,
    required this.director,
    required this.cast,
    required this.synopsis,
    required this.rating,
    required this.image,
    required this.wiki,
    this.isAdded = false,
  });
}
