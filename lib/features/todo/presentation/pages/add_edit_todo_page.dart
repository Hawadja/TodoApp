/*import 'package:flutter/widgets.dart';*/
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/data/models/todo_model.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_event.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_state.dart';
import 'package:go_router/go_router.dart';

class AddEditTodoPage extends StatefulWidget {
  final TodoModel? todo;
  const AddEditTodoPage({super.key, this.todo});

  @override
  State<AddEditTodoPage> createState() => _AddEditTodoPageState();
}

class _AddEditTodoPageState extends State<AddEditTodoPage> {

  final titleController = TextEditingController();

  final descriptionController = TextEditingController();


  @override
  void initState() {
    super.initState();

    if (widget.todo != null) {
      titleController.text = widget.todo!.title;
      descriptionController.text = widget.todo!.description;
    }
  }


  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
return BlocListener<TodoBloc, TodoState>(
    listener: (context, state) {
      if (state is TodoLoaded) {
        context.pop();
      }

      if (state is TodoError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(state.message),
          ),
        );
      }
    },

    child:  Scaffold(
      appBar: AppBar(
        title: Text('TodoApp'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Titre',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {

                final todo = TodoModel(
                  id: widget.todo?.id ?? '',
                  title: titleController.text,
                  description: descriptionController.text,
                  completed: widget.todo?.completed ?? false,
                );

                if (widget.todo == null) {

                  context.read<TodoBloc>().add(
                    AddTodoEvent(todo),
                  );

                } else {

                  context.read<TodoBloc>().add(
                    UpdateTodoEvent(todo),
                  );

                }

              },
              child: Text(
                widget.todo == null ? 'Ajouter' : 'Modifier',
              ),
            ),

          ],
        ),
      ),
    )
    );
  }
}