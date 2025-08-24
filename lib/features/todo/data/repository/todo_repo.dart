
import 'package:todo/features/todo/domain/repository/todo_repo.dart';
import 'package:todo/features/todo/data/data_sources/todo_remote_data_source.dart';
import 'package:todo/models/todo.dart';

class TodoRepoImp implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepoImp(this.remoteDataSource);

  @override
  Future<List<Todo>> getTodos() async {
    final todoModels = await remoteDataSource.getTodos();
    return todoModels.map((model) => model.toDomain()).toList();
  }

  @override
  Future<void> addTodo(Todo todo) {
    // TODO: implement addTodo
    throw UnimplementedError();
  }

  @override
  Future<void> updateTodo(Todo todo) {
    // TODO: implement updateTodo
    throw UnimplementedError();
  }

  @override
  Future<void> deleteTodo(String id) {
    // TODO: implement deleteTodo
    throw UnimplementedError();
  }
}