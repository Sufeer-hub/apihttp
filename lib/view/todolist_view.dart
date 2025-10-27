import 'package:apihttp/models/resp_todos.dart';
import 'package:apihttp/services/api_todo.dart';
import 'package:flutter/material.dart';

class TodolistView extends StatefulWidget {
  const TodolistView({super.key});

  @override
  State<TodolistView> createState() => _TodolistViewState();
}

class _TodolistViewState extends State<TodolistView> {
  ApiTodo apiTodo = ApiTodo();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: apiTodo.fetchtodo(),
        builder: (BuildContext context, AsyncSnapshot<List<Todos>?> snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (BuildContext context, int index) {
                return Table(
                  border: TableBorder.all(width: 1),
                  children: [
                    TableRow(
                      children: [
                        TableCell(
                          child: Text(
                            "${snapshot.data![index].id}",
                            textAlign: TextAlign.center,
                          ),
                        ),
                        TableCell(
                          child: Text(
                            "${snapshot.data![index].userId}",
                            textAlign: TextAlign.center,
                          ),
                        ),
                        TableCell(child: Text("${snapshot.data![index].todo}")),
                        TableCell(
                          child: Text(
                            "${snapshot.data![index].completed}",
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("${snapshot.error}"));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
