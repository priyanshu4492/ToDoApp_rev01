import 'package:flutter/material.dart';
import 'package:rev_todo01/util/todo_tile.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      appBar: AppBar(
        title: Center(child: Text("A C T I V I T Y")),
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView(
        children: [
          ToDoTile(
            taskName: "MAKE TOTURIAL",
            taskCompleted: false,
            onChanged: (p0) {},
          ),
          ToDoTile(
            taskName: "MAKE TOTURIAL",
            taskCompleted: false,
            onChanged: (p0) {},
          ),
        ],
      ),
    );
  }
}
