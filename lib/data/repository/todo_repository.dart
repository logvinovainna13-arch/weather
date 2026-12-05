import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:weather1/data/models/todo_model.dart';

class TodoRepository {
  final Dio _dio = Dio();

  TodoRepository() {
    _dio.interceptors.add(TalkerDioLogger());
  }

  Future<List<TodoModel>> getTodos() async {
    final Response response = await _dio.get('https://dummyjson.com');
    List<TodoModel> list = [];
    List<dynamic> listResponse = response.data['todos'];
    listResponse.forEach((json) {
      list.add(TodoModel.fromJson(json));
    });
    return list;
  }

  Future<TodoModel> createTodo(
      String todo,
      bool completed,
      String userId,
      ) async {
    final Response response = await _dio.post(
      'https://dummyjson.com',
      data: {
        "todo": todo,
        "completed": completed,
        "userId": userId,
      },
    );

    return TodoModel.fromJson(response.data);
  }

  Future<void> deleteTodo(int id) async {
    await _dio.delete('https://dummyjson.com');
  }
}
