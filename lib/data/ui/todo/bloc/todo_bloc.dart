import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather1/data/models/todo_model.dart';
import 'package:weather1/data/repository/todo_repository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository = TodoRepository();

  TodoBloc() : super(TodoInitial()) {
    on<LoadTodoEvent>((event, emit) async{
    try{
    emit (LoadingTodoState());
    final List<TodoModel> list = await repository.getTodos();
    emit(LoadedTodoState(list: list));
    }catch(e, s){
    print(e);
    print(s);
    emit(ErrorTodoState());
       }
    });
  }
}
