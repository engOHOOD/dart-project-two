import 'dart:io';

import 'package:assignment2/dataset.dart';
import 'package:assignment2/models/course_model.dart';
import 'package:assignment2/models/student_model.dart';
import 'package:assignment2/operations/student.dart';
import 'package:intl/intl.dart';

class AdminView {
  void adminHomePage() {
    int? input;

    print("-----Services-----");
    do {
      print("01: Add Course\n02: Add Student\n03: Add grades\n04: Logout");
      stdout.write("Please select service: ");
      input = int.tryParse(stdin.readLineSync()!);
      switch (input) {
        case 1:
          StudentView().listAllCourses();
          addCourse();
        case 2:
          addStudent();
        case 3:
          addGrade();
        case 4:
          exit(0);
      }
    } while (true);
  }

  void addCourse() {
    late String courseCode;
    late String courseName;
    late int? courseCredit;
    print("------- Add Course -------\nPlease enter course information");
    do {
      stdout.write("Enter Course Name: ");
      courseName = stdin.readLineSync()!;
      if (courseName.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Enter Course Code: ");
      courseCode = stdin.readLineSync()!;
      if (courseCode.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Enter Course Credit: ");
      courseCredit = int.tryParse(stdin.readLineSync()!);
      if (courseCredit != null) {
        break;
      }
    } while (true);

    final CourseModel newCourse = CourseModel(
      courseName: courseName,
      courseCode: courseCode,
      courseCredit: courseCredit,
    );
    Dataset.allCourses.add(newCourse);

    newCourse.toView();
  }

  void addStudent() {
    late String name;
    late String email;
    late String password;
    print("------- Add Student -------\nPlease enter Student information");
    do {
      stdout.write("Enter student name: ");
      name = stdin.readLineSync()!;
      if (name.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Enter student email: ");
      email = stdin.readLineSync()!;
      if (email.isNotEmpty) {
        break;
      }
    } while (true);

    do {
      stdout.write("Enter student password: ");
      password = stdin.readLineSync()!;
      if (password.isNotEmpty) {
        break;
      }
    } while (true);

    final StudentModel newStudent = StudentModel(
      id: setSID(),
      name: name,
      email: email,
      password: password,
      role: 'student',
      status: null,
      gpa: null,
    );
    Dataset.allStudents.add(newStudent);
    print(newStudent);
    newStudent.toView();
  }

  // ID Generator
  String setSID() {
    final formatter = NumberFormat("000");
    return "s${formatter.format(Dataset.allStudents.length + 1)}";
  }

  void addGrade() {
    late String id;
    late double? grade;
    late String courseCode;
    late double gpa;
    print("------- Add Grade -------");
    listAllStudents();
    do {
      stdout.write("Enter student ID: ");
      id = stdin.readLineSync()!;
      if (id.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Enter student course code: ");
      courseCode = stdin.readLineSync()!;
      if (courseCode.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Enter student grade: ");
      grade = double.tryParse(stdin.readLineSync()!);
      if (grade != null && (grade <= 100 || grade >= 0)) {
        break;
      } else {
        print("Plrease enter valid grade 0-100");
      }
    } while (true);

    var student = Dataset.allStudents.firstWhere((s) => s.id == id);

    for (final e in student.getGrades ?? []) {
      print(e["courseCode"]);
      if (e["courseCode"] == courseCode) {
        e["grade"] = grade;
        print(e["grade"]);
        e["points"] = setPoint(grade);
        print(e);
      }
    }
    student.gpa = student.claculateGpa(student.getGrades!);
    print(student.toJson());
  }

  double setPoint(double grade) {
    if (grade >= 90) {
      return 4.0;
    } else if (grade >= 80) {
      return 3.0;
    } else if (grade >= 70) {
      return 2.0;
    } else if (grade >= 60) {
      return 1.0;
    } else if (grade <= 60) {
      return 0.0;
    }
    return 0.0;
  }

  void listAllStudents() {
    print("==============================");
    print("           Students           ");
    print("==============================");
    for (var element in Dataset.allStudents) {
      element.toView();
    }
  }
}
