import 'dart:io';

import 'package:assignment2/models/course_model.dart';
import 'package:assignment2/models/enrollment_model.dart';
import 'package:assignment2/models/user_model.dart';

class StudentModel extends UserModel {
  String? status;
  double? gpa;
  List<EnrollmentModel>? enrollments;

  StudentModel({
    required super.id,
    required super.name,
    required super.email,
    required super.password,
    required super.role,
    required this.status,
    this.enrollments,
    required this.gpa,
  });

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
      "enrollments": enrollments?.map((e) => e.toJson()).toList(),
    };
  }

  @override
  toView() {
    print("""ID: $id
Name: $name
Role: $role
Email: $email
Status: $status,
GPA: $gpa,
""");
    for (var course in enrollments ?? []) {
      course.toView();
    }
  }

  double claculateGpa(List<EnrollmentModel> e) {
    double point = 0;
    double grade = 0;

    for (var i in e) {
      grade += i.getGrade!;
      point += i.point;
    }

    final gpa = point + grade / e.length;
    return gpa;
  }
}
