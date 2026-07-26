import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:todoapp/features/todo/data/models/todo_model.dart';

import '../../data/repositories/todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;

  TodoBloc(this.repository) : super(const TodoInitial()){
    on<LoadTodosEvent>(_onLoadTodos);
    on<AddTodoEvent>(_onAddTodo);
    on<DeleteTodoEvent>(_onDeleteTodo);
    on<UpdateTodoEvent>(_onUpdateTodo);
  }
  Future<void> _onLoadTodos(
    LoadTodosEvent event,
    Emitter<TodoState> emit,
  ) async {
    emit(const TodoLoading());

    try {
      final todos = await repository.getTodos();

      emit(TodoLoaded(todos));
    } catch (e) {
      emit(
        TodoError(
          e.toString(),
        ),
      );
    }
  }

  Future<void> _onAddTodo(
    AddTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
      try {
        await repository.addTodo(event.todo);

        add(const LoadTodosEvent());
      } catch (e) {
        emit(
          TodoError(
            e.toString(),
          ),
        );
      }
    }

  Future<void> _onDeleteTodo(
    DeleteTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
      try {
        await repository.deleteTodo(event.id);

        add(const LoadTodosEvent());

      } catch (e) {
        emit(
          TodoError(
            e.toString(),
          ),
        );
      }
    }

  Future<void> _onUpdateTodo(
    UpdateTodoEvent event,
    Emitter<TodoState> emit,
  ) async {
    try {
      await repository.updateTodo(event.todo);

      add(const LoadTodosEvent());
    } catch (e) {
      emit(
        TodoError(e.toString()),
      );
    }
  }
}