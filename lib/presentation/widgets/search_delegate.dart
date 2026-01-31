import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/movie_providers.dart';
import '../screens/detail_screen.dart';
import '../widgets/movie_widgets.dart';


class MovieSearchDelegate extends SearchDelegate {
  final WidgetRef ref;

  MovieSearchDelegate(this.ref);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final searchResults = ref.watch(searchMoviesProvider(query));

    return searchResults.when(
      data: (movies) {
        if (movies.isEmpty) {
          return const Center(child: Text('No movies found'));
        }
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return ListTile(
              leading: movie.posterPath.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: movie.fullPosterPath,
                      width: 50,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.movie),
                    )
                  : const SizedBox(
                      width: 50, child: Icon(Icons.movie, size: 50)),
              title: Text(movie.title),
              subtitle: Text(movie.releaseDate),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(movie: movie),
                  ),
                );
              },
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const Center(child: Text('Search for movies...'));
    }
    return buildResults(context);
  }
}
