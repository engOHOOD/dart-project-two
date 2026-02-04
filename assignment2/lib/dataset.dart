import 'dart:convert';
import 'dart:io';

import 'package:assignment2/models/course_model.dart';
import 'package:assignment2/models/enrollment_model.dart';
import 'package:assignment2/models/student_model.dart';
import 'package:assignment2/models/user_model.dart';

class Dataset {
  static List<UserModel> allUsers = [];
  static List<StudentModel> allStudents = [];
  static List<CourseModel> allCourses = [];
  static Future<void> loadUserDataset() async {
    File users = File("data/user.json");
    // print(users);
    List userList = await jsonDecode(await users.readAsString());
    // print(userList);
    for (var i in userList) {
      await Future.delayed((Duration(seconds: 1)));

      if (i["role"] == "student") {
        allUsers.add(
          StudentModel(
            id: i["id"],
            name: i["name"],
            email: i["email"],
            password: i["password"],
            role: i["role"],
            status: i["status"],
            gpa: i["gpa"].toDouble(),
            enrollments: (i["enrollments"] as List?)
                ?.map(
                  (e) => EnrollmentModel(
                    grade: (e["grade"] as num).toDouble(),
                    point: (e["points"] as num).toDouble(),
                    course: e["courseCode"],
                  ),
                )
                .toList(),
          ),
        );
      } else {
        allUsers.add(
          UserModel(
            id: i["id"],
            name: i["name"],
            email: i["email"],
            password: i["password"],
            role: i["role"],
          ),
        );
      }
      print(allUsers);
    }
    print(allUsers);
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
