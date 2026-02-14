import 'package:flutter/material.dart';
import 'package:rev_todo01/util/todo_tile.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  //list of todotasks
  List toDoList = [
    ["make toturial", false],
    ["homework", false],
  ];

  //check box was tapped

  void checkBoxChanged(bool? value, int index) {
setState(() {
  toDoList[index][1]=!toDoList[index][1];
});

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      appBar: AppBar(
        title: Center(child: Text("A C T I V I T Y")),
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            onChanged: (value) => checkBoxChanged(value, index),
            taskCompleted: toDoList[index][1],
            taskName: toDoList[index][0],
          );
        },
      ),
    );
  }
}
