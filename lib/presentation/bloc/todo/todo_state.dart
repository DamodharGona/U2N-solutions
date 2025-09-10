import '../../../domain/entities/todo.dart';

abstract class TodoState {}

class TodoInitial extends TodoState {}

class TodoLoading extends TodoState {}

class TodoLoaded extends TodoState {
  TodoLoaded({required this.todos});
  final List<Todo> todos;
}

class TodoError extends TodoState {
  TodoError({required this.message});
  final String message;
}
