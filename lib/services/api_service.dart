import 'dart:convert';
import 'dart:io';

import 'package:apihttp/models/post/post.dart';
import 'package:apihttp/models/resp_products.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class ApiService {
  //GET   POST  PUT DELETE
  final String baseurl = "https://dummyjson.com";
  Future<List<Products>?> fetchproductsall() async {
    //http unable to process URL so need to convert to URI
    Uri url = Uri.parse("$baseurl/products");
    //there exist a chance of exception so use try catch
    try {
      //fetch data from api using http.get("uri") it is in Response DataType
      final response = await http.get(url);
      //check wether it is success or not 200-299 success responses
      if (response.statusCode == 200) {
        //to convert data which is in response.body to json type we use jsonDecode()
        var json = jsonDecode(response.body);
        //if we have json ,we can get  RespProductsAll object using RespProductsAll.fromJson(json)
        RespProducts resp = RespProducts.fromJson(json);
        //using object we can retrieve list
        var plist = resp.products;
        return plist;
      }
      // if(response.statusCode==HttpStatus.ok){
      //
      // }
    } catch (e) {
      debugPrint("Exception:::::::::$e");
    }
  }

  //https://dummyjson.com/products/search?q=phone
  Future<List<Products>?> searchProducts(String query) async {
    //http unable to process URL so need to convert to URI
    Uri url = Uri.parse("$baseurl/products/search?q=$query");
    //there exist a chance of exception so use try catch
    try {
      //fetch data from api using http.get("uri") it is in Response DataType
      final response = await http.get(url);
      //check wether it is success or not 200-299 success responses
      if (response.statusCode == 200) {
        //to convert data which is in response.body to json type we use jsonDecode()
        var json = jsonDecode(response.body);
        //if we have json ,we can get  RespProductsAll object using RespProductsAll.fromJson(json)
        RespProducts resp = RespProducts.fromJson(json);
        //using object we can retrieve list
        var plist = resp.products;
        return plist;
      }
      // if(response.statusCode==HttpStatus.ok){
      //
      // }
    } catch (e) {
      debugPrint("Exception:::::::::$e");
    }
  }

  final String baseurl2 = "https://jsonplaceholder.typicode.com/posts";
  Future<List<Post>?> getposts() async {
    Uri url = Uri.parse("$baseurl2/posts");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        var jsonlist = jsonDecode(response.body) as List;
        return jsonlist.map((singlejson) {
          return Post.fromJson(singlejson);
        }).toList();
      }
    } catch (e) {
      print(e);
    }
  }

  // Future<List<Todos>?> gettodos() async {
  //   Uri url=Uri.parse("${baseurl.trim()}/todos");
  //   try{
  //     print("${baseurl.trim()}/todos");
  //      final response=await http.get(url,headers: null);
  //      if(response.statusCode==200){
  //        var json=jsonDecode(response.body);
  //       var resp= RespTodos.fromJson(json);
  //       return resp.todos;
  //      }

  //   }
  //       catch(e){
  //         print(e);
  //       }
  // }
}
