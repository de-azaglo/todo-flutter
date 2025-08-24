import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/domain/repository/todo_repo.dart';
import 'package:todo/models/todo.dart';

class TodoCubit extends Cubit<List<Todo>> {
  final TodoRepository todoRepository;

  TodoCubit(this.todoRepository) : super([]) {
    loadTodos();
  }

  Future<void> loadTodos() async {
    print('cubit');
    final todos = await todoRepository.getTodos();

    emit(todos);
  }
}
