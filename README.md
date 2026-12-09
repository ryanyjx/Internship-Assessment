# Student Management App

A simple Student Management application developed using Flutter and Dart.

## Features

- Display student records
- Add new students
- Validate student ID, name and email
- Prevent duplicate student IDs
- Search students by name
- Filter students by course
- Delete students with confirmation

## Technologies Used

- Flutter
- Dart
- Visual Studio Code

## Prerequisites

- Flutter SDK
- Dart SDK (included with Flutter)
- Git
- Android Studio (for Android Emulator)
- Google Chrome (for web testing)
- Visual Studio Code (recommended)

## Required Versions

- Flutter: 3.50.1
- Dart: 3.14.0
- Git: 2.46.2.windows.1

## Installation

1. Clone the repository:

   git clone https://github.com/ryanyjx/Internship-Assessment

2. Navigate to the project folder:

   cd internship_assessment

3. Install dependencies:

   flutter pub get



## How to Run

To run the application in Google Chrome:

flutter run -d chrome

To run the application on Android Emulator:

flutter run

Make sure your Android Emulator is running and detected by Flutter first. You can check using:

flutter devices

## Target Platforms

- Android (Android Emulator)
- Web (Google Chrome)
- Operating System: Windows

## Validation Rules

- Student ID must start with STU followed by exactly 3 digits (e.g. STU001).
- Student IDs must be unique.
- Student name must contain at least 2 characters.
- Email must follow a valid email format (e.g. john@gmail.com).
- All fields are required.

## Data Storage

Student records are stored temporarily in memory and reset when the application restarts.

## Known Setup Issues

- If Chrome does not appear as an available Flutter device, enable web support using:

  flutter config --enable-web

- Run `flutter doctor` to check for missing Flutter dependencies or configuration issues.