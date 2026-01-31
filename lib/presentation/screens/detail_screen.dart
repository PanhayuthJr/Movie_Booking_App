import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../../data/models/movie_model.dart';
import '../providers/movie_providers.dart';
import '../providers/booking_providers.dart';
import '../theme/app_theme.dart';
import 'cinema_screen.dart';

class DetailScreen extends ConsumerWidget {
  final Movie movie;

  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailsAsync = ref.watch(movieDetailsProvider(movie.id));
    final castAsync = ref.watch(movieCastProvider(movie.id));
    final trailersAsync = ref.watch(movieTrailersProvider(movie.id));
    final similarAsync = ref.watch(similarMoviesProvider(movie.id));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                   movie.backdropPath.isNotEmpty ? CachedNetworkImage(
                    imageUrl: movie.fullBackdropPath,
                    fit: BoxFit.cover,
                  ) : Container(color: Colors.grey[900]),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppTheme.backgroundColor],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                       const Icon(Icons.star, color: Colors.amber, size: 20),
                       const SizedBox(width: 4),
                       Text(movie.voteAverage.toStringAsFixed(1)),
                       const SizedBox(width: 16),
                       const Icon(Icons.calendar_today, color: Colors.grey, size: 16),
                       const SizedBox(width: 4),
                       Text(movie.releaseDate),
                       detailsAsync.when(
                         data: (details) => Row(
                           children: [
                             if (details.runtime != null) ...[
                               const SizedBox(width: 16),
                               const Icon(Icons.timer, color: Colors.grey, size: 16),
                               const SizedBox(width: 4),
                               Text('${details.runtime} min'),
                             ],
                           ],
                         ),
                         loading: () => const SizedBox(),
                         error: (_, __) => const SizedBox(),
                       ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  detailsAsync.when(
                    data: (details) => Wrap(
                      spacing: 8,
                      children: details.genres?.map((g) => Chip(
                        label: Text(g, style: const TextStyle(fontSize: 12)),
                        backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                        side: BorderSide.none,
                      )).toList() ?? [],
                    ),
                    loading: () => const SizedBox(),
                    error: (_, __) => const SizedBox(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Overview',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.overview,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Cast Section
                  _buildSectionTitle(context, 'Top Cast'),
                  const SizedBox(height: 12),
                  castAsync.when(
                    data: (cast) => SizedBox(
                      height: 160,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: cast.length.clamp(0, 10),
                        itemBuilder: (context, index) {
                          final person = cast[index];
                          return Container(
                            width: 100,
                            margin: const EdgeInsets.only(right: 12),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: person.profilePath.isNotEmpty ? CachedNetworkImage(
                                    imageUrl: person.fullProfilePath,
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ) : Container(
                                    width: 80, 
                                    height: 80, 
                                    color: Colors.grey[800],
                                    child: const Icon(Icons.person, color: Colors.white),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  person.name,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  person.character,
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    loading: () => _buildShimmerGrid(80, 80),
                    error: (_, __) => const Text('Failed to load cast'),
                  ),

                  const SizedBox(height: 24),

                  // Trailers Section
                  _buildSectionTitle(context, 'Trailers'),
                  const SizedBox(height: 12),
                  trailersAsync.when(
                    data: (trailers) => trailers.isEmpty 
                      ? const Text('No trailers available')
                      : SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: trailers.length,
                          itemBuilder: (context, index) {
                            final trailer = trailers[index];
                            return GestureDetector(
                              onTap: () {
                                // TODO: Implementation of video player or opening browser
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Opening trailer: ${trailer.name}')),
                                );
                              },
                              child: Container(
                                width: 200,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.grey[900],
                                  image: DecorationImage(
                                    image: NetworkImage('https://img.youtube.com/vi/${trailer.key}/0.jpg'),
                                    fit: BoxFit.cover,
                                    opacity: 0.6,
                                  ),
                                ),
                                child: const Center(
                                  child: Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    loading: () => _buildShimmerGrid(200, 120),
                    error: (_, __) => const Text('Failed to load trailers'),
                  ),

                  const SizedBox(height: 24),

                  // Similar Movies Section
                  _buildSectionTitle(context, 'Similar Movies'),
                  const SizedBox(height: 12),
                  similarAsync.when(
                    data: (movies) => SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          final m = movies[index];
                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => DetailScreen(movie: m)),
                            ),
                            child: Container(
                              width: 130,
                              margin: const EdgeInsets.only(right: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: m.posterPath.isNotEmpty ? CachedNetworkImage(
                                      imageUrl: m.fullPosterPath,
                                      height: 160,
                                      width: 130,
                                      fit: BoxFit.cover,
                                    ) : Container(height: 160, width: 130, color: Colors.grey[800]),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    m.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    loading: () => _buildShimmerGrid(130, 160),
                    error: (_, __) => const Text('Failed to load similar movies'),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ElevatedButton(
            onPressed: () {
              // Reset selected cinema and showtime before starting a new booking
              ref.read(selectedCinemaProvider.notifier).state = null;
              ref.read(selectedShowtimeProvider.notifier).state = null;
              
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CinemaScreen(movie: movie),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Book Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildShimmerGrid(double width, double height) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[900]!,
      highlightColor: Colors.grey[800]!,
      child: SizedBox(
        height: height + 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 5,
          itemBuilder: (_, __) => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
