import 'dart:io';

import 'package:assignment2/dataset.dart';
import 'package:assignment2/models/student_model.dart';
import 'package:assignment2/models/user_model.dart';
import 'package:assignment2/operations/admin.dart';
import 'package:assignment2/operations/student.dart';

class LoginUI {
  static late UserModel currentUser;
  static late StudentModel currentstudent;
  // 1-Welcome
  void renderWelcome() {
    print("""==========================================
   UNIVERSITY MANAGEMENT SYSTEM - v1.0
==========================================""");
    print("");
  }

  // 2-Login
  void login() {
    late int? role;
    late String email;
    late String password;
    print("Please log in to continue.");
    do {
      stdout.write("01: Admin    02:Student: ");
      role = int.tryParse(stdin.readLineSync()!);
      if (role != null && (role == 1 || role == 2)) {
        break;
      }
    } while (true);
    do {
      stdout.write("Email: ");
      email = stdin.readLineSync()!;
      if (email.isNotEmpty) {
        break;
      }
    } while (true);
    do {
      stdout.write("Passwords: ");
      password = stdin.readLineSync()!;
      if (password.isNotEmpty) {
        break;
      }
    } while (true);
    _authenticater(email, password, role);
  }

  // 3-Authenticater
  void _authenticater(String email, String password, int role) {
    try {
      // Admin
      if (role == 1) {
        currentUser = Dataset.allUsers.firstWhere(
          (u) => u.email == email && u.password == password,
        );
        currentUser.toView();
        print("---You have successfully logged in!---\n");
        AdminView().adminHomePage();
        //Student
      } else if (role == 2) {
        currentstudent = Dataset.allStudents.firstWhere(
          (u) => u.email == email && u.password == password,
        );
        currentstudent.toView();
        print("---You have successfully logged in!---\n");
        StudentView().studentHomePage();
      }
    } catch (e) {
      print("---Wrong email or password, please try again $e---\n");
    }
  }
}
