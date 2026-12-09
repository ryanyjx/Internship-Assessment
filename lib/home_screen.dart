import 'package:flutter/material.dart';

import 'student.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Student> students = [
    Student(
      id: 'STU001',
      name: 'John Tan',
      email: 'john@gmail.com',
      course: 'Computer Science',
    ),
    Student(
      id: 'STU002',
      name: 'Sarah Lee',
      email: 'sarah@gmail.com',
      course: 'Information Technology',
    ),
    Student(
      id: 'STU003',
      name: 'Adam Lim',
      email: 'adam@gmail.com',
      course: 'Software Engineering',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Student Records',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
