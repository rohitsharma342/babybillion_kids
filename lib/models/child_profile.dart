class ChildProfile {
  final String id;
  final String name;
  final DateTime dateOfBirth;
  final String ageGroup;
  final DateTime createdAt;

  ChildProfile({
    required this.id,
    required this.name,
    required this.dateOfBirth,
    required this.ageGroup,
    required this.createdAt,
  });

  factory ChildProfile.fromJson(Map<String, dynamic> json) {
    return ChildProfile(
      id: json['id'],
      name: json['name'],
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      ageGroup: json['ageGroup'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'ageGroup': ageGroup,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  int get age {
    final now = DateTime.now();
    final diff = now.difference(dateOfBirth);
    return (diff.inDays / 365).floor();
  }
}