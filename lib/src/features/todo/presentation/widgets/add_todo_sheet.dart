import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../data/models/todo_model.dart';
import '../../logic/todo_cubit.dart';

class AddTodoSheet extends StatelessWidget {
  AddTodoSheet({super.key});

  final TextEditingController todoController = TextEditingController();
  final uuid = const Uuid();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: todoController,
              decoration: const InputDecoration(
                hintText: "Enter todo title...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (todoController.text.isNotEmpty) {
                    final newTodo = TodoModel(
                      id: uuid.v4(),
                      title: todoController.text,
                    );
                    BlocProvider.of<TodoCubit>(context).addTodo(newTodo);
                    Navigator.pop(context);
                  }
                },
                child: const Text("Add Todo"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
