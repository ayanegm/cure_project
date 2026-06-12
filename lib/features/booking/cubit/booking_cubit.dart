import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cure_project_1/features/booking/cubit/booking_state.dart';
import 'package:cure_project_1/features/booking/models/booking_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class BookingCubit extends Cubit<BookingState>{
BookingCubit() : super(BookingInitial());
final Box _bookingBox = Hive.box('bookings_box');
  String? serviceName;
  String? selectedDay;
  String? duration;
  String? period='AM';
  String? patientNote;
  void setService(String service){
    serviceName=service;
  }
  void changeDay(String day) {
    selectedDay = day;
  }
  void changePeriod(String per) {
    period = per;
  }
  void changeDuration(String dur) {
    duration = dur;
  }

Future<void> submitBooking(String note) async {
  patientNote = note;
  emit(BookingLoading());
  
  print(" serviceName: $serviceName");
  print(" selectedDay: $selectedDay");
  print(" period: $period");
  print(" duration: $duration");

  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(BookingError(errorMessage: 'User not authenticated. Please login again.'));
      return;
    }
    
    if (serviceName == null || selectedDay == null || period == null || duration == null) {
      String missing = "";
      if (serviceName == null) missing += " [  serviceName] ";
      if (selectedDay == null) missing += " [ selectedDay] ";
      if (period == null) missing += " [ period] ";
      if (duration == null) missing += " [ duration] ";
      
      emit(BookingError(errorMessage: 'البيانات دي ضايعة:$missing'));
      return;
    }
    
    BookingModel booking = BookingModel(
      serviceName: serviceName!, 
      selectedDay: selectedDay!, 
      period: period!, 
      patientNote: note.isEmpty ? null : note, 
      timestamp: DateTime.now().toString(), 
      duration: duration!
    );
    final Map<String, dynamic> bookingData = booking.toMap();
List cachedBookings = _bookingBox.get('my_bookings', defaultValue: []);
      cachedBookings.add(bookingData);
      await _bookingBox.put('my_bookings', cachedBookings);
    await FirebaseFirestore.instance.collection('bookings').add(booking.toMap());
    emit(BookingSuccess());
  } catch (e) {
    emit(BookingError(errorMessage: e.toString()));
  }
}
void loadMyBookBookings(){
  List cached=_bookingBox.get('my_bookings',defaultValue: []);
  if(cached.isNotEmpty){
    print("Loaded bookings from local storage successfully!");
  }
}
}