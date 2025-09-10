import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/todo.dart';
import '../../../domain/repositories/todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc(this.repository) : super(TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodo>(_onAddTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<ToggleTodo>(_onToggleTodo);
  }
  final TodoRepository repository;

  Future<void> _onLoadTodos(
    final LoadTodos event,
    final Emitter<TodoState> emit,
  ) async {
    emit(TodoLoading());
    try {
      final todos = await repository.getTodos();
      emit(TodoLoaded(todos: todos));
    } on Exception catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }

  Future<void> _onAddTodo(
    final AddTodo event,
    final Emitter<TodoState> emit,
  ) async {
    try {
      final todo = Todo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        description: event.description,
        isCompleted: false,
        createdAt: DateTime.now(),
      );
      await repository.addTodo(todo);
      add(LoadTodos());
    } on Exception catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }

  Future<void> _onDeleteTodo(
    final DeleteTodo event,
    final Emitter<TodoState> emit,
  ) async {
    try {
      await repository.deleteTodo(event.id);
      add(LoadTodos());
    } on Exception catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }

  Future<void> _onToggleTodo(
    final ToggleTodo event,
    final Emitter<TodoState> emit,
  ) async {
    try {
      await repository.toggleTodo(event.id);
      add(LoadTodos());
    } on Exception catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }
}
