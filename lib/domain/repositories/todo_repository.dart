import '../entities/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> getTodos();
  Future<void> addTodo(final Todo todo);
  Future<void> deleteTodo(final String id);
  Future<void> toggleTodo(final String id);
}
