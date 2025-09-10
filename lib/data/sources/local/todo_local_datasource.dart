import 'package:hive_flutter/hive_flutter.dart';

import '../../../domain/entities/todo.dart';

abstract class TodoLocalDatasource {
  Future<List<Todo>> getTodos();
  Future<Todo> getTodoById(final String id);
  Future<Todo> createTodo(final Todo todo);
  Future<Todo> updateTodo(final Todo todo);
  Future<void> deleteTodo(final String id);
  Future<void> clearAllTodos();
  Future<List<Todo>> searchTodos(final String query);
  Future<List<Todo>> getCompletedTodos();
  Future<List<Todo>> getPendingTodos();
}

class TodoLocalDatasourceImpl implements TodoLocalDatasource {
  static const String _boxName = 'todos';
  late Box<Todo> _box;

  /// Initialize the Hive box
  Future<void> init() async {
    _box = await Hive.openBox<Todo>(_boxName);
  }

  @override
  Future<List<Todo>> getTodos() async {
    try {
      final todos = _box.values.toList();
      // Sort by creation date (newest first)
      todos.sort((final a, final b) => b.createdAt.compareTo(a.createdAt));
      return todos;
    } catch (e) {
      throw Exception('Failed to get todos from local storage: $e');
    }
  }

  @override
  Future<Todo> getTodoById(final String id) async {
    try {
      final todo = _box.get(id);
      if (todo == null) {
        throw Exception('Todo with id $id not found');
      }
      return todo;
    } catch (e) {
      throw Exception('Failed to get todo by id: $e');
    }
  }

  @override
  Future<Todo> createTodo(final Todo todo) async {
    try {
      await _box.put(todo.id, todo);
      return todo;
    } catch (e) {
      throw Exception('Failed to create todo: $e');
    }
  }

  @override
  Future<Todo> updateTodo(final Todo todo) async {
    try {
      await _box.put(todo.id, todo);
      return todo;
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  @override
  Future<void> deleteTodo(final String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }

  @override
  Future<void> clearAllTodos() async {
    try {
      await _box.clear();
    } catch (e) {
      throw Exception('Failed to clear all todos: $e');
    }
  }

  @override
  Future<List<Todo>> searchTodos(final String query) async {
    try {
      final allTodos = await getTodos();
      if (query.isEmpty) return allTodos;

      return allTodos
          .where(
            (final todo) =>
                todo.title.toLowerCase().contains(query.toLowerCase()) ||
                todo.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to search todos: $e');
    }
  }

  @override
  Future<List<Todo>> getCompletedTodos() async {
    try {
      final allTodos = await getTodos();
      return allTodos.where((final todo) => todo.isCompleted).toList();
    } catch (e) {
      throw Exception('Failed to get completed todos: $e');
    }
  }

  @override
  Future<List<Todo>> getPendingTodos() async {
    try {
      final allTodos = await getTodos();
      return allTodos.where((final todo) => !todo.isCompleted).toList();
    } catch (e) {
      throw Exception('Failed to get pending todos: $e');
    }
  }

  /// Get todos by priority level
  Future<List<Todo>> getTodosByPriority(final String priority) async {
    try {
      final allTodos = await getTodos();
      return allTodos.where((final todo) => todo.priority == priority).toList();
    } catch (e) {
      throw Exception('Failed to get todos by priority: $e');
    }
  }

  /// Get overdue todos
  Future<List<Todo>> getOverdueTodos() async {
    try {
      final allTodos = await getTodos();
      return allTodos.where((final todo) => todo.isOverdue).toList();
    } catch (e) {
      throw Exception('Failed to get overdue todos: $e');
    }
  }

  /// Get todos due soon
  Future<List<Todo>> getTodosDueSoon() async {
    try {
      final allTodos = await getTodos();
      return allTodos.where((final todo) => todo.isDueSoon).toList();
    } catch (e) {
      throw Exception('Failed to get todos due soon: $e');
    }
  }

  /// Get todos created today
  Future<List<Todo>> getTodosCreatedToday() async {
    try {
      final allTodos = await getTodos();
      final today = DateTime.now();
      return allTodos
          .where(
            (final todo) =>
                todo.createdAt.year == today.year &&
                todo.createdAt.month == today.month &&
                todo.createdAt.day == today.day,
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to get todos created today: $e');
    }
  }

  /// Get todos created this week
  Future<List<Todo>> getTodosCreatedThisWeek() async {
    try {
      final allTodos = await getTodos();
      final now = DateTime.now();
      final weekAgo = now.subtract(const Duration(days: 7));

      return allTodos
          .where(
            (final todo) =>
                todo.createdAt.isAfter(weekAgo) && todo.createdAt.isBefore(now),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to get todos created this week: $e');
    }
  }

  /// Get statistics
  Future<Map<String, int>> getStatistics() async {
    try {
      final allTodos = await getTodos();
      final completed = allTodos.where((final todo) => todo.isCompleted).length;
      final pending = allTodos.where((final todo) => !todo.isCompleted).length;
      final overdue = allTodos.where((final todo) => todo.isOverdue).length;
      final dueSoon = allTodos.where((final todo) => todo.isDueSoon).length;

      return {
        'total': allTodos.length,
        'completed': completed,
        'pending': pending,
        'overdue': overdue,
        'dueSoon': dueSoon,
      };
    } catch (e) {
      throw Exception('Failed to get statistics: $e');
    }
  }

  /// Close the Hive box
  Future<void> close() async {
    await _box.close();
  }
}
