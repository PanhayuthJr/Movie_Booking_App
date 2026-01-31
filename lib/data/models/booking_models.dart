import 'movie_model.dart';

enum SeatState { available, selected, booked }

class Cinema {
  final String id;
  final String name;
  final String location;
  final double rating;
  final String imageUrl;

  Cinema({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.imageUrl,
  });
}

class Showtime {
  final String id;
  final String cinemaId;
  final int movieId;
  final String time;
  final DateTime date;

  Showtime({
    required this.id,
    required this.cinemaId,
    required this.movieId,
    required this.time,
    required this.date,
  });
}

class Seat {
  final String id;
  final int row;
  final int column;
  final SeatState state;

  Seat({
    required this.id,
    required this.row,
    required this.column,
    this.state = SeatState.available,
  });

  Seat copyWith({SeatState? state}) {
    return Seat(
      id: id,
      row: row,
      column: column,
      state: state ?? this.state,
    );
  }
}

class Booking {
  final String id;
  final Movie movie;
  final Cinema cinema;
  final Showtime showtime;
  final List<Seat> selectedSeats;
  final double totalPrice;
  final DateTime bookingDate;

  Booking({
    required this.id,
    required this.movie,
    required this.cinema,
    required this.showtime,
    required this.selectedSeats,
    required this.totalPrice,
    required this.bookingDate,
  });
}
