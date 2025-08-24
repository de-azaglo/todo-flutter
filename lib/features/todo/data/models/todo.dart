import 'package:todo/models/todo.dart';

class TodoModel {
  final int id;
  final String text;
  final bool isCompleted;
  final String createdAt;

  TodoModel({
    required this.id,
    required this.text,
    this.isCompleted = false,
    required this.createdAt,
  });

  TodoModel toggleCompletion() {
    return TodoModel(
      id: id,
      text: text,
      isCompleted: !isCompleted,
      createdAt: createdAt,
    );
  }

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      text: json['title'],
      isCompleted: json['completed'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'is_completed': isCompleted,
      'created_at': createdAt,
    };
  }

  TodoModel.fromDomain(Todo todo)
      : id = todo.id,
        text = todo.text,
        isCompleted = todo.isCompleted,
        createdAt = todo.createdAt.toIso8601String();

  Todo toDomain() {
    return Todo(
      id: id,
      text: text,
      isCompleted: isCompleted,
      createdAt: DateTime.parse(createdAt),
    );
  }
}