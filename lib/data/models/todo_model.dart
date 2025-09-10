import '../../domain/entities/todo.dart';

class TodoModel extends Todo {
  const TodoModel({
    required super.id,
    required super.title,
    required super.description,
    required super.isCompleted,
    required super.createdAt,
  });

  factory TodoModel.fromEntity(final Todo todo) => TodoModel(
    id: todo.id,
    title: todo.title,
    description: todo.description,
    isCompleted: todo.isCompleted,
    createdAt: todo.createdAt,
  );

  factory TodoModel.fromJson(final Map<String, dynamic> json) => TodoModel(
    id: json['id']?.toString() ?? '',
    title: json['title'] ?? '',
    description:
        json['body'] ??
        '', // JSONPlaceholder uses 'body' instead of 'description'
    isCompleted: json['completed'] ?? false, // JSONPlaceholder uses 'completed'
    createdAt: DateTime.now(), // JSONPlaceholder doesn't provide createdAt
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': description, // JSONPlaceholder uses 'body' instead of 'description'
    'completed': isCompleted, // JSONPlaceholder uses 'completed'
    'userId': 1, // JSONPlaceholder requires userId
  };
}
