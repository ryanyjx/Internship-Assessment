import 'package:flutter/material.dart';

import 'student.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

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

  void addStudent() {
    String selectedCourse = 'Computer Science';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Student'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: idController,
                decoration: const InputDecoration(labelText: 'Student ID'),
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Student Name'),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Student Email'),
              ),
              DropdownButtonFormField<String>(
                value: selectedCourse,
                decoration: const InputDecoration(labelText: 'Course'),
                items:
                    [
                      'Computer Science',
                      'Information Technology',
                      'Software Engineering',
                    ].map((course) {
                      return DropdownMenuItem<String>(
                        value: course,
                        child: Text(course),
                      );
                    }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    selectedCourse = value;
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  students.add(
                    Student(
                      id: idController.text,
                      name: nameController.text,
                      email: emailController.text,
                      course: selectedCourse,
                    ),
                  );
                });
                idController.clear();
                nameController.clear();
                emailController.clear();

                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: addStudent,
            icon: const Icon(Icons.add),
            tooltip: 'Add Student',
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(
                student.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${student.id}\n${student.email}\n${student.course}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
