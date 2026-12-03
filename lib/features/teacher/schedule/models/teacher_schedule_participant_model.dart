import '../../classrooms/models/teacher_classroom_model.dart';
import '../../classrooms/models/teacher_classroom_group_model.dart';

class TeacherScheduleParticipantModel {
  final TeacherClassroomModel classroom;

  final List<TeacherClassroomGroupModel> groups;

  const TeacherScheduleParticipantModel({
    required this.classroom,
    this.groups = const [],
  });

  factory TeacherScheduleParticipantModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return TeacherScheduleParticipantModel(
      classroom: TeacherClassroomModel.fromJson(
        Map<String, dynamic>.from(json['classroom'] ?? {}),
      ),
      groups: (json['groups'] as List? ?? [])
          .map(
            (group) => TeacherClassroomGroupModel.fromJson(
              Map<String, dynamic>.from(group),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'classroom': classroom.toJson(),
      'groups': groups.map((group) => group.toJson()).toList(),
    };
  }

  bool get isWholeClass => groups.isEmpty;

  bool get hasGroups => groups.isNotEmpty;

  String get displayName {
    if (isWholeClass) {
      return classroom.name;
    }

    return '${classroom.name} (${groups.map((g) => g.name).join(", ")})';
  }
}