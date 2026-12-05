import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather1/data/ui/todo/bloc/todo_bloc.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TodoBloc _todoBloc = TodoBloc();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          bloc: _todoBloc,
          builder: (context, state) {
            if (state is ErrorTodoState) {
              return const Text('Error');
            }
            if (state is LoadingTodoState) {
              return const CircularProgressIndicator.adaptive();
            }
            if (state is LoadedTodoState) {
              return ListView.separated(
                separatorBuilder: (context, index) => const Divider(),
                itemCount: state.list.length,
                itemBuilder: (context, index) {
                  return Text(
                    state.list[index].todo,
                    style: const TextStyle(fontSize: 30),
                  );
                },
              );
            }
            return TextButton(
              onPressed: () {
                _todoBloc.add(LoadTodoEvent());
              },
              child: const Text('Load'),
            );
          },
        ),
      ),
    );
  }
}
