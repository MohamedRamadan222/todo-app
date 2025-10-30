import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:todo_app/src/features/todo/data/models/todo_model.dart';
import 'package:todo_app/src/features/todo/logic/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());
  final Box<TodoModel> todoBox = Hive.box<TodoModel>('todos_box');

  /// Get all todos
  void getTodos() {
    emit(TodoLoading());
    final todos = todoBox.values.toList();
    emit(TodoLoaded(todos));
  }

  /// Add todo
  Future<void> addTodo(TodoModel todo) async {
    emit(TodoLoading());
    await todoBox.put(todo.id, todo);
    getTodos();
  }

  /// toggle done update
  Future<void> toggleTodoStatus(TodoModel todo) async {
    emit(TodoLoading());
    final update = todo.copyWith(isDone: !todo.isDone);
    await todoBox.put(todo.id, update);
    getTodos();
  }

  /// Delete todo
  Future<void> deleteTodo(String id) async {
    emit(TodoLoading());
    await todoBox.delete(id);
    getTodos();
  }
}
