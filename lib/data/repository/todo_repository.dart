import 'package:dio/dio.dart';
import 'package:weather1/data/models/todo_model.dart';

class TodoRepository {
  final Dio _dio= Dio();

  Future<List<TodoModel>> getTodos() async {
    final Response response = await _dio.get('https://dummyjson.com/todos');
    List<TodoModel> list = [];
    List<dynamic> listResponse = response.data['todos'];
    listResponse.forEach((json){
      list.add(TodoModel.fromJson(json));
    });
    return list;
  }
}