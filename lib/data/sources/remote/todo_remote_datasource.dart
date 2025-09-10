import '../../../core/constants/app_constants.dart';
import '../../../core/network/dio_client.dart';
import '../../models/todo_model.dart';

abstract class TodoRemoteDatasource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> addTodo(final TodoModel todo);
  Future<void> deleteTodo(final String id);
  Future<TodoModel> toggleTodo(final String id);
}

class TodoRemoteDatasourceImpl implements TodoRemoteDatasource {
  TodoRemoteDatasourceImpl({required final DioClient dioClient})
    : _dioClient = dioClient;
  final DioClient _dioClient;

  @override
  Future<List<TodoModel>> getTodos() async {
    final response = await _dioClient.dio.get(AppConstants.todosEndpoint);

    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((final json) => TodoModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch todos: ${response.statusCode}');
    }
  }

  @override
  Future<TodoModel> addTodo(final TodoModel todo) async {
    final response = await _dioClient.dio.post(
      AppConstants.todosEndpoint,
      data: todo.toJson(),
    );

    if (response.statusCode == 201) {
      return TodoModel.fromJson(response.data);
    } else {
      throw Exception('Failed to add todo: ${response.statusCode}');
    }
  }

  @override
  Future<void> deleteTodo(final String id) async {
    final response = await _dioClient.dio.delete(
      '${AppConstants.todosEndpoint}/$id',
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete todo: ${response.statusCode}');
    }
  }

  @override
  Future<TodoModel> toggleTodo(final String id) async {
    // First get the current todo
    final getResponse = await _dioClient.dio.get(
      '${AppConstants.todosEndpoint}/$id',
    );

    if (getResponse.statusCode != 200) {
      throw Exception(
        'Failed to get todo for toggle: ${getResponse.statusCode}',
      );
    }

    final currentTodo = TodoModel.fromJson(getResponse.data);
    final updatedTodo = TodoModel(
      id: currentTodo.id,
      title: currentTodo.title,
      description: currentTodo.description,
      isCompleted: !currentTodo.isCompleted,
      createdAt: currentTodo.createdAt,
    );

    // Update the todo
    final updateResponse = await _dioClient.dio.put(
      '${AppConstants.todosEndpoint}/$id',
      data: updatedTodo.toJson(),
    );

    if (updateResponse.statusCode == 200) {
      return TodoModel.fromJson(updateResponse.data);
    } else {
      throw Exception('Failed to toggle todo: ${updateResponse.statusCode}');
    }
  }
}
