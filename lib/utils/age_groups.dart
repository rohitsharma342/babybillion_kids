import 'package:flutter/material.dart';

class AgeGroupData {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String description;

  const AgeGroupData({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class AgeGroups {
  static const List<AgeGroupData> groups = [
    AgeGroupData(
      label: 'Toddler',
      value: 'Toddler (1-3 years)',
      icon: Icons.child_care,
      color: Color(0xFFFF6B6B),
      description: '1-3 years',
    ),
    AgeGroupData(
      label: 'Preschooler',
      value: 'Preschooler (3-5 years)',
      icon: Icons.school,
      color: Color(0xFF4ECDC4),
      description: '3-5 years',
    ),
    AgeGroupData(
      label: 'Early Elementary',
      value: 'Early Elementary (5-8 years)',
      icon: Icons.auto_stories,
      color: Color(0xFF45B7D1),
      description: '5-8 years',
    ),
    AgeGroupData(
      label: 'Elementary',
      value: 'Elementary (8-12 years)',
      icon: Icons.psychology,
      color: Color(0xFF96CEB4),
      description: '8-12 years',
    ),
    AgeGroupData(
      label: 'Preteen',
      value: 'Preteen (12+ years)',
      icon: Icons.groups,
      color: Color(0xFFFECEA8),
      description: '12+ years',
    ),
  ];

  static AgeGroupData? getByValue(String value) {
    try {
      return groups.firstWhere((group) => group.value == value);
    } catch (e) {
      return null;
    }
  }

  static AgeGroupData? getByAge(int age) {
    if (age >= 1 && age < 3) {
      return groups[0]; // Toddler
    } else if (age >= 3 && age < 5) {
      return groups[1]; // Preschooler
    } else if (age >= 5 && age < 8) {
      return groups[2]; // Early Elementary
    } else if (age >= 8 && age < 12) {
      return groups[3]; // Elementary
    } else if (age >= 12) {
      return groups[4]; // Preteen
    }
    return null;
  }
}