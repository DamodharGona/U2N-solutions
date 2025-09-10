abstract class TodoEvent {}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  AddTodo({required this.title, required this.description});
  final String title;
  final String description;
}

class DeleteTodo extends TodoEvent {
  DeleteTodo({required this.id});
  final String id;
}

class ToggleTodo extends TodoEvent {
  ToggleTodo({required this.id});
  final String id;
}
