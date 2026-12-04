class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String experience;
  final double rating;
  final String avatar;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.rating,
    required this.avatar,
  });

  String get singleLineName => name.replaceAll('\n', ' ');
}