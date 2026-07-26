import 'package:go_router/go_router.dart';
import 'package:todoapp/views/home/home_page.dart';
import 'package:todoapp/features/todo/presentation/pages/add_edit_todo_page.dart';
import 'package:todoapp/features/todo/data/models/todo_model.dart';

class AppRouter {

  static final router = GoRouter(
    routes: [

      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),

      GoRoute(
        path: '/add',
        builder: (context, state) => const AddEditTodoPage(),
      ),

      GoRoute(
        path: '/edit',
        builder: (context, state) {
          final todo = state.extra as TodoModel;

          return AddEditTodoPage(
            todo: todo,
          );
        },
      ),

    ],
  );
}