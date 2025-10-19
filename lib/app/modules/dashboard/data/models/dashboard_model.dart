import 'package:todo_project/app/modules/dashboard/data/models/task_model.dart';
import 'package:todo_project/app/modules/dashboard/data/models/user_model.dart';


class DashboardResponse {
  final UserModel? user;
  final List<TaskModel>? tasks;

  DashboardResponse({
    this.user,
    this.tasks,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic>? json) {
    if (json == null) throw FormatException("Invalid Response JSON: null input");
    try {
      return DashboardResponse(
        user: json['user'] != null
            ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
            : null,
        tasks: (json['tasks'] as List<dynamic>?)
            ?.map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
            [],
      );
    } catch (e) {
      throw FormatException("Error parsing DashboardResponse: $e");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user?.toJson(),
      'tasks': tasks?.map((e) => e.toJson()).toList() ?? [],
    };
  }

  @override
  String toString() =>
      'DashboardResponse(user: $user, tasksCount: ${tasks?.length ?? 0})';
}