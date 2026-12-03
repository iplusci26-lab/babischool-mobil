
import 'teacher_assignment_model.dart';
import 'teacher_info_model.dart';

class TeacherClassroomsResponseModel {
  //----------------------------------------------------------
  // DONNEES
  //----------------------------------------------------------

  final TeacherInfoModel teacher;
  final List<TeacherAssignmentModel> classes;
  final int totalStudents;

  const TeacherClassroomsResponseModel({
    required this.teacher,
    required this.classes,
    this.totalStudents = 0,
  });

  //----------------------------------------------------------
  // JSON
  //----------------------------------------------------------

  factory TeacherClassroomsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return TeacherClassroomsResponseModel(
      teacher: TeacherInfoModel.fromJson(
        json["teacher"],
      ),
      classes: (json["classes"] as List)
          .map(
            (item) => TeacherAssignmentModel.fromJson(
              item,
            ),
          )
          .toList(),
      totalStudents: (json["total_students"] as num?)?.toInt() ?? 0,
    );
  }

  //----------------------------------------------------------
  // TO JSON
  //----------------------------------------------------------

  Map<String, dynamic> toJson() {
    return {
      "teacher": teacher.toJson(),
      "total_students": totalStudents,
      "classes": classes
          .map((e) => e.toJson())
          .toList(),
    };
  }

  //----------------------------------------------------------
  // COPY WITH
  //----------------------------------------------------------

  TeacherClassroomsResponseModel copyWith({
    TeacherInfoModel? teacher,
    List<TeacherAssignmentModel>? classes,
    int? totalStudents,
  }) {
    return TeacherClassroomsResponseModel(
      teacher: teacher ?? this.teacher,
      classes: classes ?? this.classes,
      totalStudents: totalStudents ?? this.totalStudents,
    );
  }

  //----------------------------------------------------------
  // HELPERS
  //----------------------------------------------------------

  bool get isEmpty => classes.isEmpty;

  bool get isNotEmpty => classes.isNotEmpty;

  int get totalClasses {
    return classes
        .map((assignment) => assignment.classroom.id)
        .toSet()
        .length;
  }

  int get totalTodayCourses {
    return classes.fold(
      0,
      (sum, assignment) => sum + assignment.todayCourses,
    );
  }

  List<TeacherAssignmentModel> get primaryAssignments {
    return classes
        .where((assignment) => assignment.isPrimary)
        .toList();
  }

  List<TeacherAssignmentModel> get secondaryAssignments {
    return classes
        .where((assignment) => !assignment.isPrimary)
        .toList();
  }

  //----------------------------------------------------------
  // TOSTRING
  //----------------------------------------------------------

  @override
  String toString() {
    return "TeacherClassroomsResponseModel("
        "teacher: ${teacher.name}, "
        "classes: ${classes.length}, "
        "totalStudents: $totalStudents)";
  }

  //----------------------------------------------------------
  // EQUALITY
  //----------------------------------------------------------

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is TeacherClassroomsResponseModel &&
        other.teacher == teacher &&
        other.classes == classes &&
        other.totalStudents == totalStudents;
  }

  @override
  int get hashCode {
    return Object.hash(
      teacher,
      Object.hashAll(classes),
      totalStudents,
    );
  }
}
