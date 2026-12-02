import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  List<Movie>? _cachedMovies;
  List<Movie> getMovies() {
    final List<Movie>? cachedMovies = _cachedMovies;
    if (cachedMovies != null) {
      return cachedMovies;
    }

    return const [
      Movie(
        id: 'movie-1',
        title: 'The Bad Guys',
        synopsis:
            'A crew of notorious animal criminals pretends to reform in order to pull off their '
            'biggest heist yet, only to discover they might actually enjoy being good.',
        ageRating: 'PG',
        screeningTime: 'Saturday 21 Nov 2026 17:30',
        price: 7.99,
        posterPath: 'assets/images/the_bad_guys_movie_poster.jpg',
      ),
      Movie(
        id: 'movie-2',
        title: 'The Bad Guys 2',
        synopsis:
            'Trying to go straight, the reformed crew is pulled back into action when a new '
            'all-female crew of criminals sets them up for a high-stakes heist that tests their '
            'loyalty and their new image.',
        ageRating: 'PG',
        screeningTime: 'Saturday 21 Nov 2026 19:30',
        price: 7.99,
        posterPath: 'assets/images/the_bad_guys_2_movie_poster.jpg',
      ),
    ];
  }

  Future<List<Movie>> loadMoviesFromAsset({
    String assetPath = 'assets/data/movies.json',
  }) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final dynamic decodedData = jsonDecode(jsonString);
    final List<dynamic> jsonList = decodedData as List<dynamic>;
    final List<Movie> loadedMovies = [];

    for (final dynamic item in jsonList) {
      final Map<String, dynamic> itemMap = item as Map<String, dynamic>;
      final Movie movie = Movie.fromJson(itemMap);
      loadedMovies.add(movie);
    }

    _cachedMovies = loadedMovies;
    return loadedMovies;
  }

  Movie? getMovieById(String id) {
    for (final movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
