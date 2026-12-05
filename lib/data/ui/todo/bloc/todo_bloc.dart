import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather1/data/models/todo_model.dart';
import 'package:weather1/data/repository/todo_repository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository = TodoRepository();

  TodoBloc() : super(TodoInitial()) {
    on<LoadTodoEvent>((event, emit) async {
      try {
        emit(LoadingTodoState());
        final List<TodoModel> list = await repository.getTodos();
        emit(LoadedTodoState(list: list));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });

    on<CreateTodoEvent>((event, emit) async {
      try {
        emit(LoadingTodoState());
        final TodoModel todoModel = await repository.createTodo(
          event.todo,
          event.completed,
          event.userId,
        );
        emit(SuccessCreatedTodoState(todoModel: todoModel));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });

    on<DeleteTodoEvent>((event, emit) async {
      if (state is LoadedTodoState) {
        final currentList = List<TodoModel>.from((state as LoadedTodoState).list);
        try {
          await repository.deleteTodo(event.id);
          currentList.removeWhere((item) => item.id == event.id);
          emit(LoadedTodoState(list: currentList));
        } catch (e, s) {
          print(e);
          print(s);
          emit(ErrorTodoState());
        }
      }
    });
  }
}
