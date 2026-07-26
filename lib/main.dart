import 'package:flutter/material.dart';
import 'package:todoapp/core/routeur/app_router.dart';
import 'package:todoapp/core/dependency_injection/injector.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_event.dart';

void main() {
  setupInjector();
  runApp(
    BlocProvider(
      create: (context) => getIt<TodoBloc>()
        ..add(const LoadTodosEvent()),

      child: const TodoApp(),
    ),
  );
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
    debugShowCheckedModeBanner: false,
    title: 'Todo App',
    routerConfig: AppRouter.router,
  );
  }
}
