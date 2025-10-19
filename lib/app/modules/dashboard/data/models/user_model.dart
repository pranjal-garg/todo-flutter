class UserModel {
  final String? email;
  final String? name;
  final int? tasks;

  UserModel({
    this.email,
    this.name,
    this.tasks,
  });

  factory UserModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) throw FormatException("Invalid User JSON: null input");
    try {
      return UserModel(
        email: json['email'] as String?,
        name: json['name'] as String?,
        tasks: json['tasks'] is int
            ? json['tasks'] as int
            : int.tryParse(json['tasks'].toString()) ?? 0,
      );
    } catch (e) {
      throw FormatException("Error parsing UserModel: $e");
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email ?? '',
      'name': name ?? '',
      'tasks': tasks ?? 0,
    };
  }

  @override
  String toString() => 'UserModel(email: $email, name: $name, tasks: $tasks)';
}
