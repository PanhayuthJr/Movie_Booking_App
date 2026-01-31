import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie_model.dart';
import '../providers/booking_providers.dart';
import 'showtime_screen.dart';

class CinemaScreen extends ConsumerWidget {
  final Movie movie;

  const CinemaScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cinemas = ref.watch(cinemasProvider);
    final selectedCinema = ref.watch(selectedCinemaProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Cinema'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cinemas.length,
        itemBuilder: (context, index) {
          final cinema = cinemas[index];
          final isSelected = selectedCinema?.id == cinema.id;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isSelected ? Theme.of(context).primaryColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              title: Text(
                cinema.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(cinema.location),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    cinema.rating.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              onTap: () {
                ref.read(selectedCinemaProvider.notifier).state = cinema;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShowtimeScreen(movie: movie),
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
