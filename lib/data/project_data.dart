import 'package:flutter/material.dart';

class Project {
  final String title;
  final String description;
  final String category;
  final Color color;

  const Project({
    required this.title,
    required this.description,
    required this.category,
    required this.color,
  });
}

class ContactInfo {
  final IconData icon;
  final String text;

  const ContactInfo({
    required this.icon,
    required this.text,
  });
}

const String profileName = 'Sara Ali';
const String profileRole = 'Flutter & UI Specialist';
const String profileInitials = 'SA';
const String profileTagline = 'Design & build clean, responsive apps with precision and care.';
const String profileBio =
    ' I am a Web and mobile application developer, I build apps with minimal interfaces and readable code.';

const List<String> skills = ['Flutter', 'Dart', 'UI Design', 'React js', 'Node js', 'Git'];

const List<Project> projects = [
  Project(
    title: 'Weather App',
    description: 'Shows daily forecasts and clean temperature charts.',
    category: 'Mobile',
    color: Color(0xFFA68E68),
  ),
  Project(
    title: 'Task Tracker',
    description: 'Helps organize daily tasks with simple reminders.',
    category: 'Productivity',
    color: Color(0xFF8C734E),
  ),
  Project(
    title: 'Portfolio Site',
    description: 'A responsive personal website built with Flutter Web.',
    category: 'Web',
    color: Color(0xFF6F6558),
  ),
];

const List<ContactInfo> contacts = [
  ContactInfo(icon: Icons.email_outlined, text: 'sara.ali@example.com'),
  ContactInfo(icon: Icons.phone_outlined, text: '+251 99 999 9999'),
  ContactInfo(icon: Icons.location_on_outlined, text: 'Addis Ababa, Ethiopia'),
];

