import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/src/features/todo/data/models/todo_model.dart';
import 'package:todo_app/src/features/todo/logic/todo_cubit.dart';

class TodoItem extends StatelessWidget {
  final TodoModel todo;

  const TodoItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        BlocProvider.of<TodoCubit>(context).deleteTodo(todo.id);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: todo.isDone
              ? Colors.green.withValues(alpha: 0.15)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: todo.isDone ? Colors.green : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: todo.isDone,
              onChanged: (_) {
                BlocProvider.of<TodoCubit>(context).toggleTodoStatus(todo);
              },
            ),
            Expanded(
              child: Text(
                todo.title,
                style: TextStyle(
                  fontSize: 18,
                  decoration: todo.isDone ? TextDecoration.lineThrough : null,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                BlocProvider.of<TodoCubit>(context).deleteTodo(todo.id);
              },
              icon: const Icon(CupertinoIcons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
