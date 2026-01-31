import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/booking_models.dart';
import '../../data/models/movie_model.dart';
import 'movie_providers.dart';

// --- CINEMA PROVIDER ---
final cinemasProvider = Provider<List<Cinema>>((ref) {
  return [
    Cinema(
      id: 'c1',
      name: 'Legend 271 Mega Mall',
      location: 'Chip Mong 271 Mega Mall, 3rd Floor',
      rating: 5.0,
      imageUrl: 'assets/images/legend_271.png',
    ),
    Cinema(
      id: 'c2',
      name: 'Legend Eden Garden',
      location: 'Eden Garden, Phnom Penh City Center',
      rating: 4.8,
      imageUrl: 'assets/images/legend_eden.jpg',
    ),
    Cinema(
      id: 'c3',
      name: 'Legend Olympia',
      location: 'Olympia Mall, 6th Floor',
      rating: 4.7,
      imageUrl: 'assets/images/legend_olympia.jpg',
    ),
    Cinema(
      id: 'c4',
      name: 'Legend Meanchey',
      location: 'Stueng Meanchey',
      rating: 4.5,
      imageUrl: 'https://images.unsplash.com/photo-1595769816263-9b910be24d5f?q=80&w=800&auto=format&fit=crop',
    ),
  ];
});

final selectedCinemaProvider = StateProvider<Cinema?>((ref) => null);

// --- SHOWTIME PROVIDER ---
final showtimesProvider = Provider.family<List<Showtime>, int>((ref, movieId) {
  final cinema = ref.watch(selectedCinemaProvider);
  if (cinema == null) return [];
  
  // Generating mock showtimes for the next 3 days
  final List<Showtime> showtimes = [];
  final times = ['10:00 AM', '01:30 PM', '04:45 PM', '08:00 PM', '10:30 PM'];
  
  for (int i = 0; i < 3; i++) {
    final date = DateTime.now().add(Duration(days: i));
    for (var time in times) {
      showtimes.add(Showtime(
        id: 's_${cinema.id}_${movieId}_${i}_$time',
        cinemaId: cinema.id,
        movieId: movieId,
        time: time,
        date: date,
      ));
    }
  }
  return showtimes;
});

final selectedShowtimeProvider = StateProvider<Showtime?>((ref) => null);

// --- SEAT PROVIDER ---
class SeatNotifier extends StateNotifier<List<Seat>> {
  SeatNotifier() : super([]) {
    _initializeSeats();
  }

  void _initializeSeats() {
    final List<Seat> seats = [];
    for (int row = 0; row < 8; row++) {
      for (int col = 0; col < 8; col++) {
        // Randomly marking some seats as booked for demo purposes
        final isBooked = (row + col) % 7 == 0;
        seats.add(Seat(
          id: 'seat_${row}_${col}',
          row: row,
          column: col,
          state: isBooked ? SeatState.booked : SeatState.available,
        ));
      }
    }
    state = seats;
  }

  void toggleSeat(String seatId) {
    state = state.map((seat) {
      if (seat.id == seatId) {
        if (seat.state == SeatState.available) {
          return seat.copyWith(state: SeatState.selected);
        } else if (seat.state == SeatState.selected) {
          return seat.copyWith(state: SeatState.available);
        }
      }
      return seat;
    }).toList();
  }

  void resetSelection() {
    state = state.map((seat) {
      if (seat.state == SeatState.selected) {
        return seat.copyWith(state: SeatState.available);
      }
      return seat;
    }).toList();
  }
}

final seatProvider = StateNotifierProvider<SeatNotifier, List<Seat>>((ref) {
  return SeatNotifier();
});

final selectedSeatsProvider = Provider<List<Seat>>((ref) {
  final allSeats = ref.watch(seatProvider);
  return allSeats.where((s) => s.state == SeatState.selected).toList();
});

final totalPriceProvider = Provider<double>((ref) {
  final selectedSeats = ref.watch(selectedSeatsProvider);
  return selectedSeats.length * 12.0; // Mock price $12 per seat
});

// --- BOOKING PROVIDER ---
class BookingNotifier extends StateNotifier<Booking?> {
  BookingNotifier() : super(null);

  void createBooking({
    required Movie movie,
    required Cinema cinema,
    required Showtime showtime,
    required List<Seat> selectedSeats,
    required double totalPrice,
  }) {
    state = Booking(
      id: 'BK-${DateTime.now().millisecondsSinceEpoch}',
      movie: movie,
      cinema: cinema,
      showtime: showtime,
      selectedSeats: selectedSeats,
      totalPrice: totalPrice,
      bookingDate: DateTime.now(),
    );
  }
  
  void clearBooking() {
    state = null;
  }
}

final bookingProvider = StateNotifierProvider<BookingNotifier, Booking?>((ref) {
  return BookingNotifier();
});
