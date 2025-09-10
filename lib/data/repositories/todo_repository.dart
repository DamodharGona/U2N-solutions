import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../models/todo_model.dart';
import '../sources/local/todo_local_datasource.dart';
import '../sources/remote/todo_remote_datasource.dart';

class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
  });
  final TodoRemoteDatasource remoteDatasource;
  final TodoLocalDatasource localDatasource;

  @override
  Future<List<Todo>> getTodos() async {
    try {
      // Try to get todos from local storage first
      return await localDatasource.getTodos();
    } on Exception {
      // Fallback to remote if local fails
      final todoModels = await remoteDatasource.getTodos();
      final todos = todoModels.map((final model) => model as Todo).toList();

      // Cache remote todos locally
      for (final todo in todos) {
        try {
          await localDatasource.createTodo(todo);
        } on Exception catch (_) {
          // Ignore cache errors
        }
      }

      return todos;
    }
  }

  @override
  Future<void> addTodo(final Todo todo) async {
    try {
      // Save to local storage first
      await localDatasource.createTodo(todo);

      // Then try to sync with remote
      final todoModel = TodoModel.fromEntity(todo);
      await remoteDatasource.addTodo(todoModel);
    } catch (e) {
      // If remote fails, at least we have it locally
      await localDatasource.createTodo(todo);
      rethrow;
    }
  }

  @override
  Future<void> deleteTodo(final String id) async {
    try {
      // Delete from local storage first
      await localDatasource.deleteTodo(id);

      // Then try to delete from remote
      await remoteDatasource.deleteTodo(id);
    } catch (e) {
      // If remote fails, at least it's deleted locally
      await localDatasource.deleteTodo(id);
      rethrow;
    }
  }

  @override
  Future<void> toggleTodo(final String id) async {
    try {
      // Get current todo from local storage
      final todo = await localDatasource.getTodoById(id);
      final updatedTodo = todo.copyWith(isCompleted: !todo.isCompleted);

      // Update local storage
      await localDatasource.updateTodo(updatedTodo);

      // Then try to sync with remote
      await remoteDatasource.toggleTodo(id);
    } catch (e) {
      // If remote fails, at least it's updated locally
      final todo = await localDatasource.getTodoById(id);
      final updatedTodo = todo.copyWith(isCompleted: !todo.isCompleted);
      await localDatasource.updateTodo(updatedTodo);
      rethrow;
    }
  }
}
