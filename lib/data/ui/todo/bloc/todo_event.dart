part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}

final class LoadTodoEvent extends TodoEvent {}

final class CreateTodoEvent extends TodoEvent {
  final String userId;
  final String todo;
  final bool completed;

  CreateTodoEvent({
    required this.userId,
    required this.todo,
    required this.completed,
  });
}

final class DeleteTodoEvent extends TodoEvent {
  final int id;

  DeleteTodoEvent({required this.id});
}
