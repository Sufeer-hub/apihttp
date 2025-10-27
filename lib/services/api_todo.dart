import 'dart:convert';

import 'package:apihttp/models/resp_todos.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiTodo {
  final String baseurl = "https://dummyjson.com";
  Future<List<Todos>?> fetchtodo() async {
    Uri url = Uri.parse("$baseurl/todos");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        RespTodos resp = RespTodos.fromJson(json);
        var todolist = resp.todos;
        return todolist;
      }
    } catch (e) {
      debugPrint("Exception::::::$e");
    }
  }
}
