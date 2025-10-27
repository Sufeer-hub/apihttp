import 'package:apihttp/models/resp_products.dart';
import 'package:apihttp/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class Productlistview extends StatefulWidget {
  const Productlistview({super.key});

  @override
  State<Productlistview> createState() => _ProductlistviewState();
}

class _ProductlistviewState extends State<Productlistview> {
  ApiService apiService = ApiService();
  List<Products>? plist = [];
  bool isloading = false;
  void toggle() {
    setState(() {
      isloading = !isloading;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetch("");
  }

  Future<void> fetch(String query) async {
    toggle();
    plist = await apiService.searchProducts(query);
    await Future.delayed(Duration(seconds: 1));
    toggle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              onChanged: (value) {
                fetch(value);
              },
              onFieldSubmitted: (value) {
                fetch(value);
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "search here",
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(child: _body()),
        ],
      ),
      // body: FutureBuilder(
      //   future: apiService.fetchproductsall(),
      //   builder:
      //       (BuildContext context, AsyncSnapshot<List<Products>?> snapshot) {
      //         if (snapshot.hasData) {
      //                                               return ListView.builder(
      //                                                 itemCount: snapshot.data!.length,
      //                                                 itemBuilder: (BuildContext context, int index) {
      //                                                   return ListTile(
      //                                                     leading: CircleAvatar(
      //                                                       backgroundImage: NetworkImage(
      //                                                         "${snapshot.data![index].thumbnail}",
      //                                                       ),
      //                                                     ),
      //                                                     title: Text("${snapshot.data![index].title}"),
      //                                                     subtitle: Text("${snapshot.data![index].description}"),
      //                                                     trailing: Text("${snapshot.data![index].price}"),
      //                                                   );
      //                                                 },
      //                                               );
      //         } else if (snapshot.hasError) {
      //           return Center(child: Text("${snapshot.error}"));
      //         } else {
      //           return Center(child: CircularProgressIndicator());
      //         }
      //       },
      // ),
    );
  }

  Widget _body() {
    if (isloading) {
      return Shimmer(
        duration: Duration(seconds: 6), //Default value
        interval: Duration(seconds: 5), //Default value: Duration(seconds: 0)
        color: Colors.grey, //Default value
        colorOpacity: .3, //Default value
        enabled: true, //Default value
        direction: ShimmerDirection.fromLTRB(), //Default Value
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              leading: CircleAvatar(backgroundColor: Colors.grey),
              title: Container(
                height: 20,
                width: double.infinity,
                color: Colors.grey.shade300,
              ),
              subtitle: Container(
                height: 20,
                width: double.infinity,
                color: Colors.grey.shade300,
              ),
            );
          },
        ),
      );
    } else if (plist!.length == 0) {
      return Center(child: Text("No data"));
    } else {
      return ListView.builder(
        itemCount: plist!.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage("${plist![index].thumbnail}"),
            ),
            title: Text("${plist![index].title}"),
            subtitle: Text("${plist![index].description}"),
          );
        },
      );
    }
  }
}
