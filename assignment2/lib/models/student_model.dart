import 'package:assignment2/dataset.dart';
import 'package:assignment2/models/course_model.dart';
import 'package:assignment2/models/user_model.dart';

class StudentModel extends UserModel {
  String? status;
  double? gpa;
  List<Map<String, dynamic>>? _enrollments;

  StudentModel({
    required super.id,
    required super.name,
    required super.email,
    required super.password,
    required super.role,
    required this.status,
    required this.gpa,
    List<Map<String, dynamic>>? enrollments,
  }) {
    _enrollments = enrollments;
  }

  @override
  Map<String, Object?> toJson() {
    return {
      "id": id,
      "role": role,
      "name": name,
      "email": email,
      "password": password,
      "status": status,
      "gpa": gpa,
      "enrollments": _enrollments,
    };
  }

  List<Map<String, dynamic>>? get getGrades {
    return _enrollments;
  }

  @override
  toView() {
    print("""ID: $id
Name: $name
Role: $role
Email: $email
""");
    print("Final Academic Report");
    print("---------------------");
    for (var course in _enrollments ?? []) {
      print(
        "Course Code: ${course["courseCode"]}|Grade:${course["grade"]}|Points:${course["points"]}",
      );
    }
    print("---------------------");
    print("""Total Credits:
GPA: $gpa
Status: $status""");
  }

  double claculateGpa(List<Map<String, dynamic>> e) {
    double point = 0;
    double credit = 0;
    double totoalPoint = 0;
    double totalCredit = 0;
    double gpa = 0;
    for (var i in e) {
      CourseModel course = Dataset.allCourses.firstWhere(
        (c) => i["courseCode"] == c.courseCode,
      );
      point = i["points"];
      credit = course.courseCredit.toDouble();
      totoalPoint=point*credit;
      totalCredit=credit;
    }
    gpa = totoalPoint / totalCredit;
    print(" = $totoalPoint +  / $totalCredit");
    return gpa;
  }
}
