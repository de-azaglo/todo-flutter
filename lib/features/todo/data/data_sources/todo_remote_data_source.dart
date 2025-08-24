import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:todo/features/todo/data/models/todo.dart';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> getTodos();
  Future<void> addTodo(TodoModel todo);
  Future<void> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final http.Client client;
  final String url = 'http://10.0.2.2:8000/api/todos';

  TodoRemoteDataSourceImpl(this.client);

  @override
  Future<List<TodoModel>> getTodos() async {
    final response = await client.get(Uri.parse(url)); 

    print(response.statusCode);
    if (response.statusCode == 200) {
      print("Success");

      final jsonList = json.decode(response.body);
      print(jsonList['data']);
      return (jsonList['data'] as List).map((json) => TodoModel.fromJson(json)).toList();
    } else {
      print("Failed to load todos");
      throw Exception('Failed to load todos');
    }
  }

  @override
  Future<void> addTodo(TodoModel todo) {
    // TODO: implement addTodo
    throw UnimplementedError();
  }

  @override
  Future<void> updateTodo(TodoModel todo) {
    // TODO: implement updateTodo
    throw UnimplementedError();
  }

  @override
  Future<void> deleteTodo(String id) {
    // TODO: implement deleteTodo
    throw UnimplementedError();
  }
}
