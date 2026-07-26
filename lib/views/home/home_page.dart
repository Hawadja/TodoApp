import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_event.dart';
import 'package:go_router/go_router.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_state.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add');
        },
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        title: const Text("Todo App"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
           if (state is TodoLoading){
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is TodoLoaded) {
            return ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                final todo = state.todos[index];

                return ListTile(
                  title: Text(todo.title),
                  subtitle: Text(todo.description),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          context.push(
                            '/edit',
                            extra: todo,
                          );
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          context.read<TodoBloc>().add(
                            DeleteTodoEvent(todo.id),
                          );
                        },
                      ),

                    ],
                  ),
                );
              },
            );
          }

          if (state is TodoError) {
            return Center(
              child: Text(state.message),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}