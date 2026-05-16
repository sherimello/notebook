import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    RxInt _counter = 0.obs;

    void increaase() {
      _counter.value++;
    }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text("Counter App", style: TextStyle(color: Colors.white)),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: increaase,
          backgroundColor: Colors.black,
          child: Icon(Icons.add, color: Colors.white),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("You have pressed the button this many times:"),
              Obx(() {
                return Text(
                  _counter.value.toString(),
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
