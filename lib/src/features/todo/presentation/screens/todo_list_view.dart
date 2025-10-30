import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/src/features/todo/logic/todo_cubit.dart';
import 'package:todo_app/src/features/todo/logic/todo_state.dart';

import '../widgets/todo_item.dart';

class TodoListView extends StatelessWidget {
  const TodoListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoCubit, TodoState>(
      builder: (context, state){
        if(state is TodoLoading){
          return const Center(child: CircularProgressIndicator());
        }
        if(state is TodoLoaded){
          if(state.todos.isEmpty){
            return const Center(child: Text('No todos yet!'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.todos.length,
            separatorBuilder: (context, index) => SizedBox(height: 8.h,),
            itemBuilder: (context,index){
              final todo =  state.todos[index];
              return TodoItem(todo: todo);
            },
          );
        }
        return const SizedBox.shrink();
      }
    );
  }
}
