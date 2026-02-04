import 'dart:convert';
import 'dart:io';

import 'package:assignment2/models/course_model.dart';
import 'package:assignment2/models/student_model.dart';
import 'package:assignment2/models/user_model.dart';

class Dataset {
  static List<UserModel> allUsers = [];
  static List<StudentModel> allStudents = [];
  static List<CourseModel> allCourses = [];
  static Future<void> loadUserDataset() async {
    File usersJson = File("data/user.json");
    List usersList = await jsonDecode(await usersJson.readAsString());
    for (var user in usersList) {
      await Future.delayed((Duration(seconds: 1)));

      allUsers.add(
        UserModel(
          id: user["id"],
          name: user["name"],
          email: user["email"],
          password: user["password"],
          role: user["role"],
        ),
      );

      print(allUsers);
    }
    print(allUsers);
  }

  static Future<void> loadStudentDataset() async {
    File studentsJson = File("data/student.json");
    List studentsList = await jsonDecode(await studentsJson.readAsString());
    for (var student in studentsList) {
      await Future.delayed((Duration(seconds: 1)));

      allStudents.add(
        StudentModel(
          id: student["id"],
          name: student["name"],
          email: student["email"],
          password: student["password"],
          role: student["role"],
          status: student["status"],
          gpa: student["gpa"].toDouble(),
          enrollments: (student["enrollments"] as List)
    .map((e) => {
          'courseCode': e['courseCode'],
          'grade': e['grade'].toDouble(),
          'points': e['points'].toDouble(),
        })
    .toList(),
        ),
      );
      print(allStudents);
    }
  }

  static Future<void> loadCourseDataset() async {
    File courses = File("data/course.json");
    List courseList = await jsonDecode(courses.readAsStringSync());
    for (var course in courseList) {
      await Future.delayed((Duration(seconds: 1)));
      allCourses.add(
        CourseModel(
          courseCode: course["courseCode"],
          courseName: course["courseName"],
          courseCredit: course["courseCredit"],
        ),
      );
      print(allCourses);
    }
  }
}
