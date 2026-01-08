import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:todo_app/components/dialog_box.dart';
import 'package:todo_app/components/todo_tile.dart';
import 'package:todo_app/data/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // database instance
  final _myBox = Hive.box('mybox');
  ToDoDataBase db = ToDoDataBase();

  @override
  void initState() {
    // if this is the 1st time openin the app, create default data
    if (_myBox.get("TASKS") == null) {
      db.createInitialData();
    } else {
      // there already exist data
      db.loadData();
    }

    super.initState();
  }

  // text controller for dialog
  final _dialogTextController = TextEditingController();

  // checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.tasks[index][1] = !db.tasks[index][1];
    });

    db.updateDataBase();
  }

  // save the task to the list
  void saveNewTask() {
    setState(() {
      db.tasks.add([_dialogTextController.text, false]);
      _dialogTextController.clear();
    });

    db.updateDataBase();
    Navigator.of(context).pop();
  }

  // create new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) => DialogBox(
        controllerForTaskNaming: _dialogTextController,
        onSave: saveNewTask,
        onCancel: () => {Navigator.of(context).pop()},
      ),
    );
  }

  // delete task
  void deleteTask(int index) {
    setState(() {
      db.tasks.removeAt(index);
    });

    db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TO DO", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      floatingActionButton: FloatingActionButton(onPressed: createNewTask, child: Icon(Icons.add)),
      body: Center(
        child: ListView.builder(
          itemCount: db.tasks.length,
          itemBuilder: (context, index) => ToDoTile(
            taskName: db.tasks[index][0],
            taskCompleted: db.tasks[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            deleteTask: (context) => deleteTask(index),
          ),
        ),
      ),
    );
  }
}
