import 'dart:io';

import 'package:assignment2/dataset.dart';
import 'package:assignment2/models/student_model.dart';
import 'package:assignment2/models/user_model.dart';
import 'package:assignment2/view/admin_view.dart';
import 'package:assignment2/view/student_view.dart';

class LoginUI {
  static late UserModel currentUser;
  static late StudentModel currentstudent;

  void renderWelcome() {
    print("""==========================================
   UNIVERSITY MANAGEMENT SYSTEM - v1.0
==========================================""");
    print("");
  }

  void login() {
    late String email;
    late String password;
    print("Please log in to continue.");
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
    _authenticater(email, password);
  }

  void _authenticater(String email, String password) {
    try {
      currentUser = Dataset.allUsers.firstWhere(
        (u) => u.email == email && u.password == password,
      );
      print(currentUser);
      print("---You have successfully logged in!---\n");
      routeUser(currentUser);
    } catch (e) {
      print("---Wrong email or password, please try again $e---\n");
    }
  }

  void routeUser(UserModel currentUser) {
    if (currentUser.role == "student") {
      currentstudent = currentUser as StudentModel;
      print(currentstudent.id);
      StudentView().studentHomePage();
    } else if (currentUser.role == "admin") {
      AdminView().adminHomePage();
    }
  }
}
