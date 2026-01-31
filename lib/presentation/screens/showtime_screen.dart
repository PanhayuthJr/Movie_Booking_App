import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../data/models/movie_model.dart';
import '../providers/booking_providers.dart';
import 'seat_selection_screen.dart';

class ShowtimeScreen extends ConsumerWidget {
  final Movie movie;

  const ShowtimeScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showtimes = ref.watch(showtimesProvider(movie.id));
    final selectedShowtime = ref.watch(selectedShowtimeProvider);
    final cinema = ref.watch(selectedCinemaProvider);

    // Grouping showtimes by date
    final Map<String, List<dynamic>> groupedShowtimes = {};
    for (var showtime in showtimes) {
      final dateStr = DateFormat('EEE, MMM d').format(showtime.date);
      if (!groupedShowtimes.containsKey(dateStr)) {
        groupedShowtimes[dateStr] = [];
      }
      groupedShowtimes[dateStr]!.add(showtime);
    }

    final dates = groupedShowtimes.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Showtime'),
      ),
      body: Column(
        children: [
          if (cinema != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    cinema.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    cinema.location,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: dates.length,
              itemBuilder: (context, index) {
                final date = dates[index];
                final times = groupedShowtimes[date]!;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Text(
                        date,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: times.map((showtime) {
                          final isSelected = selectedShowtime?.id == showtime.id;
                          return ChoiceChip(
                            label: Text(showtime.time),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                ref.read(selectedShowtimeProvider.notifier).state = showtime;
                              }
                            },
                            selectedColor: Theme.of(context).primaryColor,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.black : Colors.white,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: selectedShowtime != null
                ? () {
                    // Reset seat selection when moving to a new session
                    ref.read(seatProvider.notifier).resetSelection();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SeatSelectionScreen(movie: movie),
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text(
              'Select Seats',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
