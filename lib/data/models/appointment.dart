import 'doctor.dart';

class Appointment {
  final String title;
  final Doctor doctor;
  final String time;

  const Appointment({
    required this.title,
    required this.doctor,
    required this.time,
  });
}