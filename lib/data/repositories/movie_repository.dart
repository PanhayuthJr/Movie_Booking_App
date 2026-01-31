import 'package:dio/dio.dart';
import '../../core/constants.dart';
import '../models/movie_model.dart';

class MovieRepository {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: AppConstants.baseUrl,
    queryParameters: {'api_key': AppConstants.apiKey},
  ));

  Future<List<Movie>> getTrendingMovies() async {
    try {
      final response = await _dio.get('/trending/movie/day');
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Movie>> getPopularMovies() async {
    try {
      final response = await _dio.get('/movie/popular');
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Movie>> getTopRatedMovies() async {
    try {
      final response = await _dio.get('/movie/top_rated');
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Movie>> getUpcomingMovies() async {
    try {
      final response = await _dio.get('/movie/upcoming');
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }


  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await _dio.get('/search/movie', queryParameters: {'query': query});
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Movie> getMovieDetails(int id) async {
    try {
      final response = await _dio.get('/movie/$id');
      return Movie.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Cast>> getMovieCast(int id) async {
    try {
      final response = await _dio.get('/movie/$id/credits');
      final List results = response.data['cast'];
      return results.map((c) => Cast.fromJson(c)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<MovieTrailer>> getMovieTrailers(int id) async {
    try {
      final response = await _dio.get('/movie/$id/videos');
      final List results = response.data['results'];
      return results
          .map((v) => MovieTrailer.fromJson(v))
          .where((v) => v.site == 'YouTube' && (v.type == 'Trailer' || v.type == 'Teaser'))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Movie>> getSimilarMovies(int id) async {
    try {
      final response = await _dio.get('/movie/$id/similar');
      final List results = response.data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
