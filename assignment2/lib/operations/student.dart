import 'dart:io';

import 'package:assignment2/dataset.dart';
import 'package:assignment2/operations/login.dart';

class StudentView {
  void studentHomePage() {
    int? input;
    print("-----Services-----");
    try {
      do {
        print("01: Enroll in Course\n02: View Acadmic Record\n03:Exit");
        stdout.write("Please select service: ");
        input = int.tryParse(stdin.readLineSync()!);
        switch (input) {
          case 1:
            enroll();
          case 2:
            LoginUI.currentstudent.toView();
          case 3:
            exit(0);
        }
      } while (true);
    } catch (e) {
      print(e);
    }
  }

  void enroll() {
    late String courseCode;
    late bool isEnrolled;
    late bool isExist;
    print("------- Enroll in Course -------");
    listAllCourses();
    do {
      stdout.write("Please enter course code:");
      courseCode = stdin.readLineSync()!;
      if (courseCode.isNotEmpty) {
        isEnrolled = LoginUI.currentstudent.getGrades!.any(
          (c) => c["courseCode"] == courseCode,
        );
        print(isEnrolled);
        if (!isEnrolled) {
          isExist = Dataset.allCourses.any((c) => c.courseCode == courseCode);
          print(isExist);
          if (isExist) {
            break;
          } else {
            print("Please eneter valid course code");
          }
        } else {
          print("You are already enrolled in this course");
        }
      }
    } while (true);

    LoginUI.currentstudent.getGrades!.add({
      "courseCode": courseCode,
      "grade": 0,
      "points": 0,
    });
  }

  void listAllCourses() {
    print("==============================");
    print("           Courses           ");
    print("==============================");

    for (var course in Dataset.allCourses) {
      course.toView();
      print("--------------------\n");
    }
  }
}
