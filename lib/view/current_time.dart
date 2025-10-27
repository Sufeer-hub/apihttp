// import 'dart:async';

// import 'package:flutter/material.dart';

// class Clockkk extends StatefulWidget {
//   const Clockkk({super.key});

//   @override
//   State<Clockkk> createState() => _ClockkkState();
// }

// class _ClockkkState extends State<Clockkk> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     gettime();
//   }

//   Stream<String?> gettime() async* {
//     while (true) {
//       var d = DateTime.now();
//       yield "${d.hour}:${d.minute}:${d.second}";
//       await Future.delayed(Duration(seconds: 1));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: StreamBuilder(
//         stream: gettime(),
//         builder: (BuildContext context, AsyncSnapshot<String?> snapshot) {
//           if (snapshot.hasData) {
//             return Center(child: Text("${snapshot.data}."));
//           } else {
//             return Container();
//           }
//         },
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For date formatting

class Clockkk extends StatefulWidget {
  const Clockkk({super.key});

  @override
  State<Clockkk> createState() => _ClockkkState();
}

class _ClockkkState extends State<Clockkk> {
  @override
  void initState() {
    super.initState();
  }

  Stream<DateTime> gettime() async* {
    while (true) {
      yield DateTime.now();
      await Future.delayed(const Duration(seconds: 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.black,
      body: StreamBuilder<DateTime>(
        stream: gettime(),
        builder: (BuildContext context, AsyncSnapshot<DateTime> snapshot) {
          if (snapshot.hasData) {
            final now = snapshot.data!;
            final timeString = DateFormat('HH:mm:ss').format(now);
            final dateString = DateFormat('EEEE, MMMM d, yyyy').format(now);

            return Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(timeString),
                  const SizedBox(height: 10),
                  Text(dateString, style: const TextStyle(fontSize: 20)),
                ],
              ),
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
