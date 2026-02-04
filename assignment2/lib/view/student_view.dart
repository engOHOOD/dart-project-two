import 'dart:io';

import 'package:assignment2/dataset.dart';
import 'package:assignment2/models/enrollment_model.dart';
import 'package:assignment2/view/login_view.dart';
import 'package:path/path.dart';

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
        isEnrolled = LoginUI.currentstudent.enrollments!.any(
          (c) => c.course == courseCode,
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

    LoginUI.currentstudent.enrollments!.add(
      EnrollmentModel(grade: 0, point: 0, course: courseCode),
    );
  }

  void listAllCourses() {
    print("==============================");
    print("           Courses           ");
    print("==============================");

    for (var element in Dataset.allCourses) {
      element.toView();
    }
  }
}
