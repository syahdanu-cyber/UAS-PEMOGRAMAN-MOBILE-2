import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/todo_cubit.dart';
import 'pages/todo_home_page.dart';

void main() => runApp(const AdvancedTodoApp());

class AdvancedTodoApp extends StatelessWidget {
  const AdvancedTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Advanced Flutter To-Do',

        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),

          scaffoldBackgroundColor: Colors.grey.shade100,

          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontSize: 24,
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        home: const TodoHomePage(),
      ),
    );
  }
}
