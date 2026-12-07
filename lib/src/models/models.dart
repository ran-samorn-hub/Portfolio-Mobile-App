import 'package:flutter/material.dart';

class Project {
  final String title;
  final String category;
  final String description;
  final String details;
  final List<String> tech;
  final IconData icon;
  final String? link;

  const Project({
    required this.title,
    required this.category,
    required this.description,
    required this.details,
    required this.tech,
    required this.icon,
    this.link,
  });
}

class Education {
  final String school;
  final String degree;
  final String period;

  const Education({
    required this.school,
    required this.degree,
    required this.period,
  });
}

class Skill {
  final String name;
  final double level;

  const Skill(this.name, this.level);
}

class Experience {
  final String role;
  final String company;
  final String period;
  final String description;

  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
  });
}

class ContactItem {
  final String label;
  final String value;
  final String url;
  final IconData icon;

  const ContactItem({
    required this.label,
    required this.value,
    required this.url,
    required this.icon,
  });
}
