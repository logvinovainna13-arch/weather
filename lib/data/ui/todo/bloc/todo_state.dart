 part of 'todo_bloc.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class ErrorTodoState extends TodoState{}

 final class LoadingTodoState extends TodoState{}

 final class LoadedTodoState extends TodoState{
  final List<TodoModel> list;

  LoadedTodoState({required this.list});
 }

 final class SuccessCreatedTodoState
     extends TodoState{
 final TodoModel todoModel;

  SuccessCreatedTodoState({required this.todoModel});
 }
