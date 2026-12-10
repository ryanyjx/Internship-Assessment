// ignore_for_file: deprecated_member_use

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
  String searchQuery = '';
  String selectedFilter = 'All Courses';

  void addStudent() {
    String selectedCourse = 'None';
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Student'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Student ID
                  TextFormField(
                    controller: idController,
                    decoration: const InputDecoration(
                      labelText: 'Student ID',
                      hintText: 'e.g. STU001',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Student ID';
                      }

                      if (!RegExp(r'^STU\d{3}$').hasMatch(value.trim())) {
                        return 'Student ID must be in the format STU###';
                      }

                      if (students.any(
                        (student) =>
                            student.id.toLowerCase() ==
                            value.trim().toLowerCase(),
                      )) {
                        return 'Student ID already exists';
                      }

                      return null;
                    },
                  ),

                  // Student Name
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Student Name',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Student Name';
                      }

                      if (value.trim().length < 2) {
                        return 'Name must be at least 2 characters';
                      }

                      return null;
                    },
                  ),

                  // Email
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Email';
                      }

                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(value.trim())) {
                        return 'Please enter a valid email';
                      }

                      return null;
                    },
                  ),

                  // Course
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
                    validator: (value) {
                      if (value == null || value == 'None') {
                        return 'Please select a course';
                      }
                      return null;
                    },

                    onChanged: (value) {
                      if (value != null) {
                        selectedCourse = value;
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            // Cancel button
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            // Add button
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  setState(() {
                    students.add(
                      Student(
                        id: idController.text.trim(),
                        name: nameController.text.trim(),
                        email: emailController.text.trim(),
                        course: selectedCourse,
                      ),
                    );
                  });

                  idController.clear();
                  nameController.clear();
                  emailController.clear();

                  Navigator.pop(context);
                }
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

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Search by Name',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value.toLowerCase();
                      });
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButtonFormField<String>(
                    value: selectedFilter,
                    decoration: const InputDecoration(
                      labelText: 'Filter by Course',
                      border: OutlineInputBorder(),
                    ),
                    items:
                        [
                          'All Courses',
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
                        setState(() {
                          selectedFilter = value;
                        });
                      }
                    },
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final filteredStudents = students.where((student) {
                        final matchesSearch = student.name
                            .toLowerCase()
                            .contains(searchQuery);

                        final matchesCourse =
                            selectedFilter == 'All Courses' ||
                            student.course == selectedFilter;

                        return matchesSearch && matchesCourse;
                      }).toList();

                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredStudents.length,
                        itemBuilder: (context, index) {
                          final student = filteredStudents[index];

                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.person),
                              ),
                              title: Text(
                                student.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                '${student.id}\n${student.email}\n${student.course}',
                              ),
                              isThreeLine: true,

                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Delete Student'),
                                        content: const Text(
                                          'Are you sure you want to delete this student?',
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
                                                students.remove(student);
                                              });
                                              Navigator.pop(context);
                                            },
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
