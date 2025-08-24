import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/presentation/todo_cubit.dart';
import 'package:todo/models/todo.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    print('Home');
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: BlocBuilder<TodoCubit, List<Todo>>(
        builder: (context, todos) {
          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return ListTile(
                title: Text(todo.text),
                trailing: Checkbox(
                  value: todo.isCompleted,
                  onChanged: (value) {
                    // context.read<TodoCubit>().toggleTodoCompletion(todo);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
