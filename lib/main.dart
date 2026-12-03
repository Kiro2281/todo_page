import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_month_p4/ui/city/city_page.dart';
import 'package:flutter_month_p4/ui/todo/todo_page.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';

void main() {
  Bloc.observer = TalkerBlocObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TodoPage(),
    );
  }
}
