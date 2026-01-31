import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie_model.dart';
import '../../data/repositories/movie_repository.dart';

final movieRepositoryProvider = Provider((ref) => MovieRepository());

final trendingMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getTrendingMovies();
});

final popularMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getPopularMovies();
});

final topRatedMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getTopRatedMovies();
});

final upcomingMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getUpcomingMovies();
});

final searchMoviesProvider = FutureProvider.family<List<Movie>, String>((ref, query) async {
  if (query.isEmpty) return [];
  final repository = ref.watch(movieRepositoryProvider);
  return repository.searchMovies(query);
});

final movieDetailsProvider = FutureProvider.family<Movie, int>((ref, id) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getMovieDetails(id);
});

final movieCastProvider = FutureProvider.family<List<Cast>, int>((ref, id) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getMovieCast(id);
});

final movieTrailersProvider = FutureProvider.family<List<MovieTrailer>, int>((ref, id) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getMovieTrailers(id);
});

final similarMoviesProvider = FutureProvider.family<List<Movie>, int>((ref, id) async {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getSimilarMovies(id);
});
