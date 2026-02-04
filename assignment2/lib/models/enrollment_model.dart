class EnrollmentModel {
  double? _grade;
  final double point;
  final String course;
  EnrollmentModel({
    required double grade,
    required this.point,
    required this.course,
  }) {
    _grade = grade;
  }

  // getter
  double? get getGrade {
    return _grade;
  }

  // setter
  set setGrade(double newGrade) {
    try {
      _grade = newGrade;
    } catch (error) {
      print("error saving student grade");
    }
  }

  Map<String, Object?> toJson() {
    return {"courseCode": course, "grade": getGrade, "points": point};
  }

  void toView() {
    print("""Course Code: $course
Grade: $getGrade,
Points: $point,
     """);
  }
}
