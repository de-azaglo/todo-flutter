import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/features/todo/domain/repository/todo_repo.dart';
import 'package:todo/features/todo/presentation/home.dart';
import 'package:todo/features/todo/presentation/todo_cubit.dart';

class TodoPage extends StatelessWidget {
  final TodoRepository todoRepository;
  const TodoPage({super.key, required this.todoRepository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoCubit(todoRepository),
      child: const Home(),
      );
  }
}