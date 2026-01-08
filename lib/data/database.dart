import 'package:hive_ce_flutter/hive_flutter.dart';

class ToDoDataBase {
  // list of tasks
  List tasks = [];

  // reference the box
  final _myBox = Hive.box('mybox');

  // create initial data in database if this is the first time ever opening the app
  void createInitialData() {
    tasks = [
      ["Make tutorial", false],
      ["Do exercise", false],
    ];
  }

  // load data from hive box
  void loadData() {
    tasks = _myBox.get("TASKS");
  }

  // run anytime user makes an update
  void updateDataBase() {
    _myBox.put("TASKS", tasks);
  }
}
