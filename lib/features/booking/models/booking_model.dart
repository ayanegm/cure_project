class BookingModel {
  final String serviceName;
  final String selectedDay;
  final String period;
  final String? patientNote;
  final String timestamp;
  final String duration;
  final String status;
  final String? docId;
  BookingModel({ this.docId,this.status="Upcoming", required this.serviceName, required this.selectedDay, required this.period, this.patientNote, required this.timestamp, required this.duration});
  Map<String,dynamic>toMap(){
    return {
      'serviceName': serviceName,
      'selectedDay': selectedDay,
      'duration': duration,
      'period': period,
      'patientNote': patientNote??"",
      'timestamp': timestamp,
      'status':status
    };
  }
  factory BookingModel.fromMap(Map<String, dynamic> map,String id) {
    return BookingModel(
      docId: id,
      serviceName: map['serviceName'] ?? '',
      selectedDay: map['selectedDay'] ?? '',
      period: map['period'] ?? '',
      patientNote: map['patientNote'],
      timestamp: map['timestamp'] ?? '',
      duration: map['duration'] ?? '',
      status: map['status'] ?? 'Upcoming',
    );
  }
}