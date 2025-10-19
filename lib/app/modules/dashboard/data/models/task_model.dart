class TaskModel {
  final String? title;
  final String? description;
  final String? createdDate;
  final String? dueDate;
  final String? taskId;
  final bool? completed;

  TaskModel({
    this.title,
    this.description,
    this.createdDate,
    this.dueDate,
    this.taskId,
    this.completed,
  });

  factory TaskModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) throw FormatException("Invalid Task JSON: null input");
    try {
      return TaskModel(
        title: json['title'] as String?,
        description: json['description'] as String?,
        createdDate: json['createdDate'] as String?,
        dueDate: json['dueDate'] as String?,
        taskId: json['taskId'] as String?,
        completed: json['completed'] as bool? ?? false,
      );
    } catch (e) {
      throw FormatException("Error parsing TaskModel: $e");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title ?? '',
      'description': description ?? '',
      'createdDate': createdDate ?? '',
      'dueDate': dueDate ?? '',
      'taskId': taskId ?? '',
      'completed': completed ?? false,
    };
  }

  @override
  String toString() =>
      'TaskModel(taskId: $taskId, title: $title, completed: $completed)';
}
