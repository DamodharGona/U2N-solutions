import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'todo.g.dart';

@HiveType(typeId: 0)
class Todo extends Equatable {
  const Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });

  /// Creates a Todo with validation
  factory Todo.create({
    required final String id,
    required final String title,
    required final String description,
    final DateTime? createdAt,
  }) {
    final todo = Todo(
      id: id,
      title: title,
      description: description,
      isCompleted: false,
      createdAt: createdAt ?? DateTime.now(),
    );

    final errors = todo.validate();
    if (errors.isNotEmpty) {
      throw ArgumentError('Invalid Todo: ${errors.join(', ')}');
    }

    return todo;
  }
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final bool isCompleted;

  @HiveField(4)
  final DateTime createdAt;

  /// Validates the Todo entity and returns a list of validation errors
  List<String> validate() {
    final errors = <String>[];

    // ID validation
    if (id.isEmpty) {
      errors.add('ID cannot be empty');
    }

    // Title validation
    if (title.isEmpty) {
      errors.add('Title cannot be empty');
    } else if (title.length < 3) {
      errors.add('Title must be at least 3 characters long');
    } else if (title.length > 100) {
      errors.add('Title cannot exceed 100 characters');
    }

    // Description validation
    if (description.isEmpty) {
      errors.add('Description cannot be empty');
    } else if (description.length < 10) {
      errors.add('Description must be at least 10 characters long');
    } else if (description.length > 500) {
      errors.add('Description cannot exceed 500 characters');
    }

    // Date validation
    if (createdAt.isAfter(DateTime.now())) {
      errors.add('Created date cannot be in the future');
    }

    return errors;
  }

  /// Checks if the Todo is valid (no validation errors)
  bool get isValid => validate().isEmpty;

  /// Checks if the Todo is overdue (not completed and created more than 7 days ago)
  bool get isOverdue {
    if (isCompleted) return false;
    final daysSinceCreation = DateTime.now().difference(createdAt).inDays;
    return daysSinceCreation > 7;
  }

  /// Checks if the Todo is due soon (not completed and created 5-7 days ago)
  bool get isDueSoon {
    if (isCompleted) return false;
    final daysSinceCreation = DateTime.now().difference(createdAt).inDays;
    return daysSinceCreation >= 5 && daysSinceCreation <= 7;
  }

  /// Gets the priority level based on creation date and completion status
  String get priority {
    if (isCompleted) return 'Completed';
    if (isOverdue) return 'High';
    if (isDueSoon) return 'Medium';
    return 'Low';
  }

  Todo copyWith({
    final String? id,
    final String? title,
    final String? description,
    final bool? isCompleted,
    final DateTime? createdAt,
  }) => Todo(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    isCompleted: isCompleted ?? this.isCompleted,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, title, description, isCompleted, createdAt];

  @override
  String toString() =>
      'Todo(id: $id, title: $title, description: $description, '
      'isCompleted: $isCompleted, createdAt: $createdAt)';
}
