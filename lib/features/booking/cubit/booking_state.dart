sealed class BookingState {}
final class BookingInitial extends BookingState{}

final class BookingLoading extends BookingState{}
final class BookingSuccess extends BookingState{}
final class BookingError extends BookingState{
  final String errorMessage;

  BookingError({required this.errorMessage});
  
}


