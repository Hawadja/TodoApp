import 'package:todoapp/core/network/api_constants.dart';
import 'package:todoapp/core/network/dio_client.dart';
import 'package:todoapp/features/todo/data/models/todo_model.dart';

class TodoRepository {
  final DioClient dioClient;

  TodoRepository(this.dioClient);

  Future<List<TodoModel>> getTodos() async {
    final response = await dioClient.dio.get(ApiConstants.todos);

    final List data = response.data;

    return data.map((json) => TodoModel.fromJson(json)).toList();
  }

  Future<void> addTodo(TodoModel todo) async {
    await dioClient.dio.post(
      ApiConstants.todos,
      data: todo.toJson(),
    );
  }

  Future<void> deleteTodo(String id) async {
    await dioClient.dio.delete(
      '${ApiConstants.todos}/$id',
    );
  }

  Future<void> updateTodo(TodoModel todo) async {
    await dioClient.dio.put(
      '${ApiConstants.todos}/${todo.id}',
      data: todo.toJson(),
    );
  }

}