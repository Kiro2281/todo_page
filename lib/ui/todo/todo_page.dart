import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_month_p4/ui/todo/bloc/todo_bloc.dart';
import 'package:flutter_month_p4/ui/todo/bloc/todo_bloc.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TodoBloc _todoBloc = TodoBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          bloc: _todoBloc,
          builder: (context, state) {
            if(state is ErrorTodoState){
              return Text(
                'ОШИБКА',
                style: TextStyle(fontSize: 100, color: Colors.red),
              );
            }
            if(state is LoadingTodoState){
              return CircularProgressIndicator();
            }
            if(state is LoadedTodoState){
              return ListView.separated(
                itemCount: state.list.length,
                separatorBuilder: (BuildContext context, int index) => Divider(),
                itemBuilder: (BuildContext context, int index) {
                  return Text(state.list[index].todo);
                },
              );
            }
            return TextButton(onPressed: () {
              _todoBloc.add(LoadTodoEvent());
            }, child: Text('Load',style: TextStyle(fontSize: 50)));
          },
        ),
      ),
    );
  }
}
