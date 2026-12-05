import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dialogs/flutter_dialogs.dart';
import 'package:weather1/data/ui/todo/bloc/todo_bloc.dart';

class CreateTodoPage extends StatefulWidget {
  const CreateTodoPage({super.key});

  @override
  State<CreateTodoPage> createState() => _CreateTodoPageState();
}

class _CreateTodoPageState extends State<CreateTodoPage> {
  final TodoBloc _todoBloc = TodoBloc();

  final TextEditingController _userId = TextEditingController();
  final TextEditingController _todo = TextEditingController();
  bool isCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _todo,
              decoration: InputDecoration(hintText: 'TODO'),
            ),
            TextField(
              controller: _userId,
              decoration: InputDecoration(hintText: 'userId'),
            ),
            Checkbox(
              value: isCompleted,
              onChanged: (bool? value) {
                setState(() {
                  isCompleted = value ?? false;
                });
              },
            ),
            BlocConsumer<TodoBloc, TodoState>(
              bloc: _todoBloc,
              listener: (context, state) {
                if (state is SuccessCreatedTodoState) {
                  Navigator.pop(context);
                }
                if (state is ErrorTodoState) {
                  Future.sync(() async {
                    await showPlatformAlert(
                      context: context,
                      title: 'Error',
                      message: 'Todo error',
                    );
                  });
                }
              },
              builder: (context, state) {
                final bool isLoading = state is LoadingTodoState;
                return TextButton(
                  onPressed: isLoading
                      ? null:
                      () {
                          _todoBloc.add(
                            CreateTodoEvent(
                              userId: _userId.text,
                              todo: _todo.text,
                              completed: isCompleted,
                            ),
                          );
                        },
                  child: Text(isLoading ? "Loading.." : 'Create'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
