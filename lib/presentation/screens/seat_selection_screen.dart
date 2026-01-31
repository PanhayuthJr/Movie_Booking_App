import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/movie_model.dart';
import '../../data/models/booking_models.dart';
import '../providers/booking_providers.dart';
import 'booking_confirmation_screen.dart';

class SeatSelectionScreen extends ConsumerWidget {
  final Movie movie;

  const SeatSelectionScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seats = ref.watch(seatProvider);
    final selectedSeats = ref.watch(selectedSeatsProvider);
    final totalPrice = ref.watch(totalPriceProvider);
    final cinema = ref.watch(selectedCinemaProvider);
    final showtime = ref.watch(selectedShowtimeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
      ),

      body: Column(
        children: [
          /// SCREEN INDICATOR
          ///
          const SizedBox(height: 90),
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).primaryColor.withOpacity(0.5),
                  Theme.of(context).primaryColor.withOpacity(0.1),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(100),
              ),
            ),
            child: const Center(
              child: Text(
                'SCREEN',
                style: TextStyle(
                  color: Colors.white60,
                  letterSpacing: 8,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 100),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 16,        // 🔥 Sufficient for 13 seats + 3 aisle spaces
                  mainAxisSpacing: 0,        // No vertical gap
                  crossAxisSpacing: 0,       // No horizontal gap
                  childAspectRatio: 0.9,     // Brings rows closer vertically
                ),
                itemCount: seats.length,
                itemBuilder: (context, index) {
                  final seat = seats[index];

                  // --- AISLE LOGIC ---
                  // We create "empty" seats at specific column indexes to act as aisles
                  // For a 16-column grid, aisles after index 2 and index 13:
                  int column = index % 16;
                  bool isAisle = column == 2 || column == 13;

                  if (isAisle) {
                    return const SizedBox.shrink(); // Invisible gap
                  }

                  return GestureDetector(
                    onTap: seat.state == SeatState.booked
                        ? null
                        : () => ref.read(seatProvider.notifier).toggleSeat(seat.id),
                    child: Container(
                      alignment: Alignment.center,
                      child: Transform.scale(
                        scale: 1.6, // 🔥 Makes chairs look physically closer/touching
                        child: Icon(
                          Icons.chair,
                          size: 16,
                          color: _getSeatColor(context, seat.state),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          /// LEGEND
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLegendItem(context, 'Available', SeatState.available),
                _buildLegendItem(context, 'Selected', SeatState.selected),
                _buildLegendItem(context, 'Booked', SeatState.booked),
              ],
            ),
          ),

          /// FOOTER
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${selectedSeats.length} Seats',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    Text(
                      '\$${totalPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: selectedSeats.isNotEmpty
                      ? () {
                    if (cinema != null && showtime != null) {
                      ref
                          .read(bookingProvider.notifier)
                          .createBooking(
                        movie: movie,
                        cinema: cinema,
                        showtime: showtime,
                        selectedSeats: selectedSeats,
                        totalPrice: totalPrice,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const BookingConfirmationScreen(),
                        ),
                      );
                    }
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Book Now',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// SEAT COLOR LOGIC (UNCHANGED)
  Color _getSeatColor(BuildContext context, SeatState state) {
    switch (state) {
      case SeatState.available:
        return Colors.white24;
      case SeatState.selected:
        return Theme.of(context).primaryColor;
      case SeatState.booked:
        return Colors.redAccent.withOpacity(0.5);
    }
  }

  /// LEGEND ITEM
  Widget _buildLegendItem(
      BuildContext context, String label, SeatState state) {
    return Row(
      children: [
        Icon(
          Icons.chair,
          size: 16,
          color: _getSeatColor(context, state),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.white70),
        ),
      ],
    );
  }
}
