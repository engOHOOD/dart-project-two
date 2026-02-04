
import 'package:assignment2/dataset.dart';
import 'package:assignment2/operations/login.dart';

void main(List<String> arguments)async {

  bool isExit = false;
  // Upload Dataset from json
  await Dataset.loadUserDataset();
  await Dataset.loadStudentDataset();
  await Dataset.loadCourseDataset();

  // Program entery point
  LoginUI().renderWelcome();
    try {
      LoginUI().login();
    } catch (e) {
      print("Please enter valid data.$e");
    }
}


