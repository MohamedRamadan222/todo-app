import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/src/features/todo/logic/todo_cubit.dart';
import 'features/todo/presentation/screens/todo_home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      builder: (_, __) => BlocProvider(
        create: (_) => TodoCubit()..getTodos(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const TodoHomeScreen(),
        ),
      ),
    );
  }
}
