import 'package:flutter/material.dart';
import 'package:todo/features/splash_screen/splash_screen.dart';
import 'package:todo/features/todo/data/data_sources/todo_remote_data_source.dart';
import 'package:todo/features/todo/data/repository/todo_repo.dart';
import 'package:todo/features/todo/domain/repository/todo_repo.dart';
import 'package:todo/features/todo/presentation/todo_page.dart';
// import 'todo_card.dart';

import 'package:http/http.dart' as http;

void main() {
  final client = http.Client();
  final apiSource = TodoRemoteDataSourceImpl(client);
  final todoRepository = TodoRepoImp(apiSource);

  runApp(MyApp(todoRepository: todoRepository));
}

class MyApp extends StatelessWidget {
  final TodoRepository todoRepository;
  const MyApp({super.key, required this.todoRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // initialRoute: '/home',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => TodoPage(todoRepository: todoRepository),
        // '/add': (context) => AddTodo(),
      },
    );
  }
}
