import 'package:get_it/get_it.dart';
import 'package:todoapp/core/network/dio_client.dart';
import 'package:todoapp/features/todo/data/repositories/todo_repository.dart';
import 'package:todoapp/features/todo/presentation/bloc/todo_bloc.dart';

final getIt = GetIt.instance;

void setupInjector() {
  // Dio
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(),
  );

  // Repository
  getIt.registerLazySingleton<TodoRepository>(
    () => TodoRepository(
      getIt<DioClient>(),
    ),
  );

  // Bloc
  getIt.registerFactory<TodoBloc>(
    () => TodoBloc(
      getIt<TodoRepository>(),
    ),
  );
}