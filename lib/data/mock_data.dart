import '../core/constants/app_constants.dart';
import 'models/appointment.dart';
import 'models/doctor.dart';
import 'models/schedule_day.dart';

class MockData {
  MockData._();

  static const Doctor marcLee = Doctor(
    id: 'marc-lee',
    name: 'Dr. Marc\nLee',
    specialty: 'Cardiologist',
    experience: '10+ yrs experience',
    rating: 4.6,
    avatar: AppAssets.avatar1,
  );

  static const Doctor oliviaBennett = Doctor(
    id: 'olivia-bennett',
    name: 'Dr. Olivia\nBennett',
    specialty: 'Therapist',
    experience: '8+ yrs experience',
    rating: 4.3,
    avatar: AppAssets.avatar2,
  );

  static const Doctor brentBryant = Doctor(
    id: 'brent-bryant',
    name: 'Dr. Brent\nBryant',
    specialty: 'Physician',
    experience: '4+ yrs experience',
    rating: 4.8,
    avatar: AppAssets.avatar3,
  );

  static const Doctor ethanRoberts = Doctor(
    id: 'ethan-roberts',
    name: 'Dr. Ethan\nRoberts',
    specialty: 'Pediatrician',
    experience: '12+ yrs experience',
    rating: 4.5,
    avatar: AppAssets.avatar4,
  );

  static const Appointment upcoming = Appointment(
    title: 'Consultation with\na therapist',
    doctor: oliviaBennett,
    time: '11:00 AM',
  );

  static const List<String> homeTabs = [
    'Upcoming (3)',
    'Popular (15)',
    'Nearest (9)',
    'Recommended',
  ];

  static const List<String> doctorTabs = [
    'All Doctors (5.6k)',
    'Featured (100)',
    'Nearest (9)',
    'Recommended',
  ];

  static const String detailName = 'Dr.Ching\nMing Yang';
  static const String detailPrice = '\$92';
  static const String detailAddress = '300 Pasteur DR';
  static const String detailCity = 'Stanford';

  static const List<ScheduleDay> scheduleDays = [
    ScheduleDay('12'),
    ScheduleDay('13', image: AppAssets.day1),
    ScheduleDay('14'),
    ScheduleDay('15', image: AppAssets.day2),
    ScheduleDay('16', image: AppAssets.day3),
    ScheduleDay('17'),
    ScheduleDay('18'),
    ScheduleDay('19', image: AppAssets.day4),
    ScheduleDay('20'),
    ScheduleDay('21'),
    ScheduleDay('23', image: AppAssets.day5),
    ScheduleDay('23'),
    ScheduleDay('24', image: AppAssets.day6),
    ScheduleDay('24', image: AppAssets.day7),
    ScheduleDay('26'),
  ];

  static const List<String> times = [
    '10:00 AM',
    '11:00 AM',
    '12:00 AM',
    '06:00 PM',
    '07:00 PM',
  ];

  static const List<String> ongoingAvatars = [
    AppAssets.treat1,
    AppAssets.treat2,
    AppAssets.treat3,
  ];

  static const List<String> followUpAvatars = [
    AppAssets.treat4,
    AppAssets.treat5,
    AppAssets.treat6,
  ];
}