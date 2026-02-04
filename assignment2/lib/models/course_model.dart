class CourseModel {
  final String courseCode;
  final String courseName;
  final int courseCredit;

  CourseModel({
    required this.courseCode,
    required this.courseName,
    required this.courseCredit,
  });

  Map<String, dynamic> toJson() {
    return {
      "courseCode": courseCode,
      "courseName": courseName,
      "courseCredit": courseCredit,
    };
  }

  void toView() {
    print(
      "Course Code:$courseCode\nCourse Name:$courseName\nCourse Credit:$courseCredit",
    );
  }
}
