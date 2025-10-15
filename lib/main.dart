import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'homework_bloc.dart';
import '/homework_list.dart';
import '/add_homework.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // routes
    final GoRouter router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeworkListScreen(),
        ),
        GoRoute(
          path: '/add',
          builder: (context, state) => const AddHomeworkScreen(),
        ),
      ],
    );

    return BlocProvider(
      // the main HomeworkBloc for the app
      create: (context) => HomeworkBloc(),
      child: MaterialApp.router(
        title: 'Homework Tracker',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        routerConfig: router,
      ),
    );
  }
}